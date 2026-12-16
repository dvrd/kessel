package kessel

// Linking: decide which modules must be wrapped, resolve every imported name
// to the binding it finally denotes, and reject what cannot be linked.

import "core:slice"

bundle_link :: proc(g: ^BundleGraph) {
	bundle_link_wrap(g)
	for module in g.modules {
		bundle_link_check_module(g, module)
		if module.kind != .ESM { continue }
		for local in module.imports { bundle_link_import(g, module, local) }
		bundle_link_check_writes(g, module)
		bundle_export_names(g, module)
	}
}

// A CommonJS module is always wrapped. An ES module is wrapped when it is
// loaded lazily, and laziness spreads along static imports: a dependency of a
// lazy module must not run before that module is first asked for. An entry
// that other bundled code imports is wrapped too, so that loading its file
// from another entry does not run it.
//
// Every other module is hoisted, including one that several entries share:
// its file runs it when an entry's file imports that file, ahead of the
// entry's own code. Where that would change the evaluation order of some
// entry, the shared chunk is wrapped after all, and laziness spreads from it.
// Each round wraps at least one more chunk, so there are at most as many
// rounds as chunks.
@(private="file")
bundle_link_wrap :: proc(g: ^BundleGraph) {
	pending := make([dynamic]i32, g.alloc)
	for module in g.modules {
		if module.kind == .CJS { module.wrap = .CJS } else if module.lazy { module.wrap = .ESM }
		if module.kind == .ESM && module.is_entry && module.cross_chunk { module.wrap = .ESM }
		if module.wrap != .None { append(&pending, module.index) }
	}
	bundle_link_wrap_spread(g, &pending)
	for _ in 0..=len(g.chunks) {
		blamed := bundle_link_order_conflict(g)
		if blamed < 0 { return }
		chunk := &g.chunks[blamed]
		assert(chunk.entry < 0 || g.modules[chunk.entry].wrap != .None,
			"an entry's own modules are never shared")
		for index in chunk.modules {
			if g.modules[index].wrap != .None { continue }
			g.modules[index].wrap = .ESM
			append(&pending, index)
		}
		assert(len(pending) > 0, "a blamed chunk holds hoisted code")
		bundle_link_wrap_spread(g, &pending)
	}
	panic("each round wraps one more chunk, so the rounds end within the chunk count")
}

// Each module enters the list at most once, when its wrap first changes.
@(private="file")
bundle_link_wrap_spread :: proc(g: ^BundleGraph, pending: ^[dynamic]i32) {
	for len(pending) > 0 {
		module := g.modules[pop(pending)]
		assert(module.wrap != .None)
		for record in module.records {
			if record.kind != .Import || record.target < 0 { continue }
			target := g.modules[record.target]
			if target.wrap != .None { continue }
			assert(target.kind == .ESM)
			target.wrap = .ESM
			append(pending, target.index)
		}
	}
}

// A chunk whose hoisted code would run out of order, or -1 when there is none.
// An entry's file imports the shared chunks its order passes through, in that
// order, before its own code runs. ES evaluation then runs each chunk's
// hoisted code in one go when its import is reached, and does so once. That
// reproduces the unbundled order exactly when, for every hoisted entry:
//   • each shared chunk's events form one unbroken run, and the entry's own
//     run comes last (the entry module itself is the last event);
//   • a chunk's run is the same for every entry that reaches it;
//   • every chunk with hoisted code that loading a chunk may load as well has
//     its run earlier, since that load would otherwise run it too soon.
// The walk lists modules that tree shaking may drop later. Dropping events
// keeps each of these properties.
@(private="file")
bundle_link_order_conflict :: proc(g: ^BundleGraph) -> i32 {
	hoisted := make([]bool, len(g.chunks), g.alloc)
	for module in g.modules {
		if module.wrap == .None { hoisted[module.chunk] = true }
	}
	loads, words := bundle_chunks_loads(g)
	seen := make([]i32, len(g.modules), g.alloc)
	runs := make([][]BundleEvent, len(g.chunks), g.alloc)
	position := make([]i32, len(g.chunks), g.alloc)
	for index, ordinal in g.entries {
		entry := g.modules[index]
		if entry.wrap != .None { continue }
		events := bundle_order_walk(g, entry, seen, i32(ordinal) + 1, true)
		slice.fill(position, -1)
		blamed := bundle_link_runs_conflict(g, events[:], entry.chunk, runs, position)
		if blamed >= 0 { return blamed }
		blamed = bundle_link_loads_conflict(g, entry.chunk, position, hoisted, loads, words)
		if blamed >= 0 { return blamed }
	}
	return -1
}

// Check the third property for one entry: every chunk that the entry's file,
// or a chunk in its order, may load and that holds hoisted code must have its
// run before the loader's. The entry's own file loads after all of them.
@(private="file")
bundle_link_loads_conflict :: proc(
	g: ^BundleGraph,
	home: i32,
	position: []i32,
	hoisted: []bool,
	loads: []u64,
	words: int,
) -> i32 {
	assert(position[home] < 0, "the entry's own run has no position")
	assert(len(loads) == words * len(g.chunks))
	for loader in 0..<i32(len(g.chunks)) {
		if loader != home {
			if position[loader] < 0 { continue }
		}
		row := loads[int(loader) * words:][:words]
		for word, word_index in row {
			if word == 0 { continue }
			for bit in 0..<64 {
				if word & (1 << uint(bit)) == 0 { continue }
				loaded := i32(word_index * 64 + bit)
				// A cycle through other files leads back to the loader itself.
				if loaded == loader { continue }
				if !hoisted[loaded] { continue }
				// Loading the entry's own file from a shared one would run it early.
				if loaded == home { return loader }
				// The entry would load a chunk that its own order never reaches.
				if position[loaded] < 0 { return loaded }
				if loader == home { continue }
				if position[loaded] > position[loader] { return loader }
			}
		}
	}
	return -1
}

// Split one entry's events into runs by chunk. Sets `position` to the index
// of each chunk's run and checks the first two properties.
@(private="file")
bundle_link_runs_conflict :: proc(
	g: ^BundleGraph,
	events: []BundleEvent,
	home: i32,
	runs: [][]BundleEvent,
	position: []i32,
) -> i32 {
	assert(len(events) > 0)
	assert(g.modules[events[len(events) - 1].module].chunk == home)
	start := 0
	count := i32(0)
	for start < len(events) {
		chunk := g.modules[events[start].module].chunk
		end := start + 1
		for end < len(events) && g.modules[events[end].module].chunk == chunk { end += 1 }
		run := events[start:end]
		start = end
		if chunk == home {
			// Only the entry's own run may follow it, and that run ends the order.
			if start < len(events) { return g.modules[events[start].module].chunk }
			continue
		}
		if position[chunk] >= 0 { return chunk }
		position[chunk] = count
		count += 1
		if runs[chunk] == nil {
			runs[chunk] = run
		} else if !slice.equal(runs[chunk], run) {
			return chunk
		}
	}
	return -1
}

@(private="file")
bundle_link_check_module :: proc(g: ^BundleGraph, module: ^BundleModule) {
	if module.has_top_level_await {
		// A module that awaits lets its siblings run in the meantime. A
		// single-file bundle is sequential, so only the entry, which runs
		// last, keeps its order.
		if !module.is_entry {
			bundle_error(g, module, nil, "top-level await is only supported in the entry module")
		} else if module.wrap != .None {
			bundle_error(g, module, nil,
				"top-level await is not supported in an entry that is also loaded lazily")
		} else if g.options.format != .ESM {
			bundle_error(g, module, nil, "top-level await requires the esm output format")
		}
	}
	if module.kind == .ESM {
		// Direct eval looks bindings up by name at run time. Hoisting renames
		// bindings and replaces imports, so the evaluated text would see the
		// wrong ones, or none.
		if at, found := module.direct_eval.?; found {
			bundle_error(g, module, at, "direct eval in an ES module is not supported")
		}
		// In CommonJS output the names exist and belong to the bundle file
		// itself, so an ES module that touches them reaches the wrong object.
		// Elsewhere they are simply undefined, as they are for the module today.
		if module.uses_commonjs_objects && g.options.format == .CJS {
			bundle_warning(g, module, nil,
				"'module' and 'exports' in this ES module will refer to the bundle's own")
		}
	}
	if module.has_import_meta && g.options.format != .ESM {
		bundle_error(g, module, nil, "import.meta is not available in the %v output format",
			g.options.format)
	}
	for star in module.stars {
		record := module.records[star]
		if record.target == BUNDLE_EXTERNAL {
			// Importing a name through the star works everywhere. Listing the
			// star's names does not, because the external's exports are unknown.
			if module.wrap != .None {
				bundle_error(g, module, record.loc.start,
					"'export *' from an external module is not supported in a lazily loaded module")
			} else if module.is_entry && g.options.format != .ESM {
				bundle_error(g, module, record.loc.start,
					"'export *' from an external module in the entry requires esm output")
			}
		} else if record.target >= 0 && g.modules[record.target].kind == .CJS {
			bundle_error(g, module, record.loc.start,
				"'export *' from a CommonJS module is not supported")
		}
	}
	if module.is_entry && module.wrap == .ESM && g.options.format == .ESM {
		bundle_link_check_lazy_entry(g, module)
	}
}

// An entry that other bundled code imports is wrapped, and its file hands
// its exports on as copies taken once it has run: an export clause cannot
// name a property of the namespace object. A copy equals a live binding
// only for a binding that is never assigned again, so anything else is
// refused rather than exported stale.
@(private="file")
bundle_link_check_lazy_entry :: proc(g: ^BundleGraph, entry: ^BundleModule) {
	for name in bundle_export_names(g, entry) {
		target := bundle_resolve_hoisted(g, entry, name, 0)
		constant := target.kind == .Namespace
		if target.kind == .Symbol {
			owner := g.modules[target.module]
			constant = true
			for ref in owner.model.refs {
				if ref.kind == .Read || ref.name != target.name { continue }
				if ref.resolved == SYMBOL_UNRESOLVED { continue }
				if owner.model.symbols[ref.resolved].scope == SCOPE_ROOT { constant = false }
			}
		}
		if !constant {
			bundle_error(g, entry, nil,
				"export '%s' can change after the entry has run, which an entry that other " +
				"bundled code imports cannot express", name)
		}
	}
}

@(private="file")
bundle_link_import :: proc(g: ^BundleGraph, module: ^BundleModule, local: string) {
	target := bundle_import_target(g, module, local)
	if target.kind != .Missing && target.kind != .Ambiguous { return }
	binding := module.imports[local]
	record := module.records[binding.record]
	// The transformer keeps imports it cannot prove to be types. An unused
	// one that resolves to nothing was a type; a used one is a real error.
	if module.typescript && target.kind == .Missing && !bundle_root_name_used(module, local) {
		return
	}
	reason := "is ambiguous in" if target.kind == .Ambiguous else "is not exported by"
	bundle_error(g, module, record.loc.start, "'%s' %s '%s'", binding.name, reason,
		record.specifier)
}

@(private="file")
bundle_root_name_used :: proc(module: ^BundleModule, name: string) -> bool {
	id, found := module.model.binding_index[{SCOPE_ROOT, name}]
	return found && module.model.symbols[id].ref_count != 0
}

// An import binding is read-only. After hoisting it would be an ordinary
// variable, so an assignment that must throw would silently succeed.
@(private="file")
bundle_link_check_writes :: proc(g: ^BundleGraph, module: ^BundleModule) {
	model := &module.model
	for ref in model.refs {
		if ref.kind == .Read || ref.resolved == SYMBOL_UNRESOLVED { continue }
		symbol := model.symbols[ref.resolved]
		if symbol.scope != SCOPE_ROOT || symbol.kind != .Import { continue }
		bundle_error(g, module, ref.start, "cannot assign to import '%s'", ref.name)
	}
}

bundle_import_target :: proc(
	g: ^BundleGraph,
	module: ^BundleModule,
	local: string,
) -> BundleTarget {
	if cached, found := module.import_targets[local]; found { return cached }
	binding, is_import := module.imports[local]
	assert(is_import)
	record := module.records[binding.record]
	target: BundleTarget
	if binding.name == "*" {
		target = bundle_namespace_target(g, record.target, module.index, binding.record)
	} else {
		target = bundle_resolve_export(g, record.target, binding.name, module.index, binding.record,
			0)
	}
	module.import_targets[local] = target
	return target
}

@(private="file")
bundle_namespace_target :: proc(
	g: ^BundleGraph,
	target,
	via_module,
	via_record: i32,
) -> BundleTarget {
	if target == BUNDLE_EXTERNAL { return {.External, target, "*", via_module, via_record} }
	assert(target >= 0)
	if g.modules[target].kind == .CJS { return {.Property, target, "", via_module, via_record} }
	return {.Namespace, target, "", via_module, via_record}
}

// Follow `name` exported by `target` to its final home. Recursion mirrors the
// re-export chain; BUNDLE_RESOLVE_DEPTH_MAX bounds it and the per-module
// `resolving` set stops `export *` cycles.
bundle_resolve_export :: proc(
	g: ^BundleGraph,
	target: i32,
	name: string,
	via_module,
	via_record: i32,
	depth: int,
) -> BundleTarget {
	if target == BUNDLE_EXTERNAL { return {.External, target, name, via_module, via_record} }
	assert(target >= 0)
	module := g.modules[target]
	if module.kind == .CJS { return {.Property, target, name, via_module, via_record} }
	if module.wrap == .ESM {
		// Consumers read a lazy module through its namespace getters. Only
		// existence is checked here; the getter resolves the rest in place.
		inner := bundle_resolve_hoisted(g, module, name, depth)
		if inner.kind == .Missing || inner.kind == .Ambiguous { return inner }
		return {.Property, target, name, via_module, via_record}
	}
	return bundle_resolve_hoisted(g, module, name, depth)
}

// The home of `name` as seen from inside ES module `module`, ignoring whether
// that module is wrapped. Wrapped modules use it to build their getters.
bundle_resolve_hoisted :: proc(
	g: ^BundleGraph,
	module: ^BundleModule,
	name: string,
	depth: int,
) -> BundleTarget {
	assert(module.kind == .ESM)
	if cached, found := module.resolved[name]; found { return cached }
	if depth > BUNDLE_RESOLVE_DEPTH_MAX || module.resolving[name] { return {kind = .Missing} }
	module.resolving[name] = true
	defer delete_key(&module.resolving, name)
	result := BundleTarget{kind = .Missing}
	if exported, explicit := module.exports[name]; explicit {
		if exported.record >= 0 {
			record := module.records[exported.record]
			if exported.name == "*" {
				result = bundle_namespace_target(g, record.target, module.index, exported.record)
			} else {
				result = bundle_resolve_export(g, record.target, exported.name, module.index,
					exported.record, depth + 1)
			}
		} else if binding, is_import := module.imports[exported.name]; is_import {
			record := module.records[binding.record]
			if binding.name == "*" {
				result = bundle_namespace_target(g, record.target, module.index, binding.record)
			} else {
				result = bundle_resolve_export(g, record.target, binding.name, module.index,
					binding.record, depth + 1)
			}
		} else if _, bound := module.model.binding_index[{SCOPE_ROOT, exported.name}]; bound {
			result = {kind = .Symbol, module = module.index, name = exported.name}
		} else if exported.name == BUNDLE_DEFAULT_LOCAL {
			result = {kind = .Symbol, module = module.index, name = exported.name}
		}
	} else if name != "default" {
		result = bundle_resolve_star(g, module, name, depth)
	}
	// A miss can be an artefact of the cycle guard further up the stack, so
	// only definite answers are remembered.
	if result.kind != .Missing { module.resolved[name] = result }
	return result
}

// `export *` offers a name when exactly one binding answers to it. Two
// different bindings make the name ambiguous, which ES modules treat as absent
// from the namespace and as an error when imported by name.
@(private="file")
bundle_resolve_star :: proc(
	g: ^BundleGraph,
	module: ^BundleModule,
	name: string,
	depth: int,
) -> BundleTarget {
	found := BundleTarget{kind = .Missing}
	external_star := i32(-1)
	for star in module.stars {
		record := module.records[star]
		if record.target == BUNDLE_EXTERNAL {
			if external_star < 0 { external_star = star }
			continue
		}
		if record.target < 0 || g.modules[record.target].kind == .CJS { continue }
		candidate := bundle_resolve_export(g, record.target, name, module.index, star, depth + 1)
		if candidate.kind == .Missing { continue }
		if candidate.kind == .Ambiguous { return candidate }
		if found.kind == .Missing {
			found = candidate
		} else if found.kind != candidate.kind || found.module != candidate.module ||
		          found.name != candidate.name {
			return {kind = .Ambiguous}
		}
	}
	if found.kind == .Missing && external_star >= 0 {
		// Nothing bundled exports the name, so it can only come from the
		// external module.
		return {.External, BUNDLE_EXTERNAL, name, module.index, external_star}
	}
	return found
}

// Every name an ES module exports, sorted like a module namespace object.
// Names that only exist as types in a TypeScript source are dropped.
bundle_export_names :: proc(g: ^BundleGraph, module: ^BundleModule) -> []string {
	assert(module.kind == .ESM)
	if module.export_names_done { return module.export_names }
	module.export_names_done = true
	candidates := make(map[string]bool, g.alloc)
	for name in module.export_order { candidates[name] = true }
	// Breadth-first over `export *` edges; each module is expanded once.
	visited := make(map[i32]bool, g.alloc)
	queue := make([dynamic]i32, g.alloc)
	append(&queue, module.index)
	visited[module.index] = true
	for head := 0; head < len(queue); head += 1 {
		current := g.modules[queue[head]]
		if current != module {
			for name in current.export_order {
				if name != "default" { candidates[name] = true }
			}
		}
		for star in current.stars {
			next := current.records[star].target
			if next < 0 || visited[next] || g.modules[next].kind != .ESM { continue }
			visited[next] = true
			append(&queue, next)
		}
	}
	names := make([dynamic]string, g.alloc)
	for name in candidates {
		target := bundle_resolve_hoisted(g, module, name, 0)
		_, explicit := module.exports[name]
		if target.kind == .Missing && explicit && !module.typescript {
			bundle_error(g, module, module.exports[name].loc.start,
				"export '%s' does not resolve to a binding", name)
		}
		if target.kind == .Missing || target.kind == .Ambiguous { continue }
		append(&names, name)
	}
	slice.sort(names[:])
	module.export_names = names[:]
	return module.export_names
}

// External modules that `module` re-exports wholesale, directly or through a
// chain of `export *`. Breadth-first; each module is expanded once.
bundle_external_stars :: proc(g: ^BundleGraph, module: ^BundleModule) -> []string {
	specifiers := make([dynamic]string, g.alloc)
	visited := make(map[i32]bool, g.alloc)
	queue := make([dynamic]i32, g.alloc)
	append(&queue, module.index)
	visited[module.index] = true
	for head := 0; head < len(queue); head += 1 {
		current := g.modules[queue[head]]
		for star in current.stars {
			record := current.records[star]
			if record.target == BUNDLE_EXTERNAL {
				append(&specifiers, record.specifier)
			} else if record.target >= 0 && !visited[record.target] {
				visited[record.target] = true
				append(&queue, record.target)
			}
		}
	}
	return specifiers[:]
}
