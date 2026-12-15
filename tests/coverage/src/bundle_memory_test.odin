package coverage

import "core:slice"
import "core:strings"
import "core:testing"

import kessel "../../../src"

// A host that compiles its own sources, such as a web framework building
// pages it holds in memory, bundles them through BundleOptions.files.

@(private="file")
memory_bundle :: proc(
	t: ^testing.T, g: ^kessel.BundleGraph, files: map[string]string, entries: []string,
	resolve: kessel.BundleResolve = nil, minify := false, splitting := false, externals: []string = nil,
	minify_names := false,
) -> (kessel.BundleOutput, bool) {
	return kessel.bundle_run(g, {
		entries = entries, files = files, resolve = resolve, format = .ESM, platform = .Browser,
		minify = minify, minify_names = minify_names, source_map = true, tree_shaking = true,
		splitting = splitting, externals = externals,
	})
}

@(private="file")
diagnostics_text :: proc(g: ^kessel.BundleGraph) -> string {
	b := strings.builder_make(context.temp_allocator)
	for d in g.diagnostics { strings.write_string(&b, d.message); strings.write_byte(&b, '\n') }
	return strings.to_string(b)
}

@(test)
test_bundle_memory_reads_nothing_from_disk :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	// None of these paths exists on disk.
	files["/kessel-memory/app/main.js"] = `import {greet} from "./util"
import {unused} from "/kessel-memory/lib/runtime.js"
const button = document.querySelector("button")
button.addEventListener("click", () => import("./lazy.js").then(m => m.open()))
console.log(greet("world"))
`
	files["/kessel-memory/app/util.js"] = `export function greet(longParameterName) { return "hello " + longParameterName }
export function neverUsed() { return 1 }
`
	files["/kessel-memory/lib/runtime.js"] = `export const unused = 2`
	files["/kessel-memory/app/lazy.js"] = `export function open() { console.log("opened") }`
	g: kessel.BundleGraph
	defer kessel.bundle_destroy(&g)
	output, ok := memory_bundle(t, &g, files, {"/kessel-memory/app/main.js"}, minify = true, splitting = true)
	if !testing.expectf(t, ok, "bundle failed: %s", diagnostics_text(&g)) { return }
	// The entry, the lazily imported module, and the helpers they share.
	if !testing.expect_value(t, len(output.files), 3) { return }
	testing.expect_value(t, output.files[0].name, "main.mjs")
	testing.expect(t, output.files[0].entry)
	testing.expect_value(t, output.files[1].name, "chunk-lazy.mjs")
	testing.expect_value(t, output.files[2].name, "chunk-runtime.mjs")
	entry := output.files[0]
	// A host maps routes and errors back to sources through these.
	testing.expect_value(t, entry.entry_path, "/kessel-memory/app/main.js")
	testing.expect(t, slice.contains(entry.modules, "/kessel-memory/app/main.js"))
	testing.expect(t, slice.contains(entry.modules, "/kessel-memory/app/util.js"))
	testing.expect(t, !slice.contains(entry.modules, "/kessel-memory/app/lazy.js"))
	testing.expect_value(t, output.files[1].entry_path, "")
	testing.expect(t, slice.equal(output.files[1].modules, []string{"/kessel-memory/app/lazy.js"}))
	testing.expect_value(t, len(output.files[2].modules), 0)
	testing.expect(t, !strings.contains(output.files[2].code, "\n  "), "the shared runtime was not minified")
	testing.expect(t, strings.contains(entry.code, `import("./chunk-lazy.mjs")`))
	testing.expect(t, strings.contains(entry.code, `"hello "`))
	testing.expect(t, !strings.contains(entry.code, "longParameterName"), "minify kept a local name")
	testing.expect(t, !strings.contains(entry.code, "neverUsed"), "tree shaking kept an unused export")
	testing.expect(t, strings.contains(entry.map_json, `"kessel-memory/app/main.js"`), "source paths are relative to /")
}

@(test)
test_bundle_memory_resolves_extensionless_and_index_paths :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	files["/m/main.js"] = `import {a} from "./widgets"
import {b} from "../m/shared/b"
import {root} from "/"
import {odd} from "/m/x/../odd.js"
console.log(a, b, root, odd)
`
	files["/m/widgets/index.js"] = `export const a = "widget"`
	files["/m/shared/b.js"] = `export const b = "shared"`
	files["/index.js"] = `export const root = "root"`
	// A key that is not clean still matches when imported exactly as written.
	files["/m/x/../odd.js"] = `export const odd = "odd"`
	g: kessel.BundleGraph
	defer kessel.bundle_destroy(&g)
	output, ok := memory_bundle(t, &g, files, {"/m/main.js"})
	if !testing.expectf(t, ok, "bundle failed: %s", diagnostics_text(&g)) { return }
	for text in ([]string{`"widget"`, `"shared"`, `"root"`, `"odd"`}) {
		testing.expectf(t, strings.contains(output.files[0].code, text), "the bundle lacks %s", text)
	}
}

@(private="file")
saba_resolve :: proc(specifier, importer: string, user: rawptr) -> (path: string, external: bool, ok: bool) {
	switch specifier {
	case "saba":     return "/__saba/dom.js", false, true
	case "saba/http": return "/__saba/http.js", false, true
	case "vendor":   return "", true, true
	}
	return "", false, false
}

@(test)
test_bundle_memory_uses_the_caller_resolver :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	files["/web/page.js"] = `import {signal} from "saba"
import {get} from "saba/http"
import {chart} from "vendor"
console.log(signal(1), get, chart)
`
	files["/__saba/dom.js"] = `export function signal(value) { return () => value }`
	files["/__saba/http.js"] = `export function get() {}`
	g: kessel.BundleGraph
	defer kessel.bundle_destroy(&g)
	output, ok := memory_bundle(t, &g, files, {"/web/page.js"}, resolve = saba_resolve)
	if !testing.expectf(t, ok, "bundle failed: %s", diagnostics_text(&g)) { return }
	code := output.files[0].code
	testing.expect(t, strings.contains(code, `from "vendor"`), "an external import was not kept as written")
	testing.expect(t, !strings.contains(code, `"saba"`), "a resolved import stayed in the output")
}

@(test)
test_bundle_memory_reports_what_it_cannot_find :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	files["/w/main.js"] = `import "./missing"
import "lodash"
`
	g: kessel.BundleGraph
	defer kessel.bundle_destroy(&g)
	_, ok := memory_bundle(t, &g, files, {"/w/main.js"})
	testing.expect(t, !ok)
	text := diagnostics_text(&g)
	testing.expectf(t, strings.contains(text, "could not resolve './missing' among BundleOptions.files"), "got: %s", text)
	testing.expectf(t, strings.contains(text, "resolves only relative and absolute paths"), "got: %s", text)

	h: kessel.BundleGraph
	defer kessel.bundle_destroy(&h)
	_, entry_ok := memory_bundle(t, &h, files, {"/w/absent.js"})
	testing.expect(t, !entry_ok)
	testing.expectf(t, strings.contains(diagnostics_text(&h), "cannot read entry file '/w/absent.js'"), "got: %s", diagnostics_text(&h))

	k: kessel.BundleGraph
	defer kessel.bundle_destroy(&k)
	_, resolved_ok := memory_bundle(t, &k, files, {"/w/main.js"}, resolve = proc(specifier, importer: string, user: rawptr) -> (string, bool, bool) {
		return "/w/elsewhere.js", false, true
	})
	testing.expect(t, !resolved_ok)
	testing.expectf(t, strings.contains(diagnostics_text(&k), "which is not in BundleOptions.files"), "got: %s", diagnostics_text(&k))
}

@(test)
test_bundle_memory_entries_share_a_chunk :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	files["/site/home.js"] = `import {render} from "./shared.js"
render("home")
`
	files["/site/about.js"] = `import {render} from "./shared.js"
render("about")
`
	files["/site/shared.js"] = `export function render(page) { document.title = page }`
	g: kessel.BundleGraph
	defer kessel.bundle_destroy(&g)
	output, ok := memory_bundle(t, &g, files, {"/site/home.js", "/site/about.js"}, splitting = true)
	if !testing.expectf(t, ok, "bundle failed: %s", diagnostics_text(&g)) { return }
	shared := ""
	for file in output.files {
		if slice.contains(file.modules, "/site/shared.js") { shared = file.name }
	}
	if !testing.expect(t, shared != "", "no file holds the shared module") { return }
	entries := 0
	for file in output.files {
		if file.entry_path == "" { continue }
		entries += 1
		testing.expectf(t, slice.contains(file.imports, shared), "%s does not import %s: %v", file.name, shared, file.imports)
		testing.expect(t, !slice.contains(file.modules, "/site/shared.js"), "an entry holds the shared module")
	}
	testing.expect_value(t, entries, 2)
}

@(test)
test_bundle_memory_minifies_names_on_request :: proc(t: ^testing.T) {
	files := make(map[string]string, context.temp_allocator)
	files["/n/main.js"] = `function describeTheGreeting(name) { return "hi " + name }
class GreetingHolder { constructor() { this.text = describeTheGreeting("x") } }
document.title = new GreetingHolder().text
`
	for minify_names in ([]bool{false, true}) {
		g: kessel.BundleGraph
		output, ok := memory_bundle(t, &g, files, {"/n/main.js"}, minify = true, minify_names = minify_names)
		if testing.expectf(t, ok, "bundle failed: %s", diagnostics_text(&g)) {
			code := output.files[0].code
			kept := strings.contains(code, "describeTheGreeting") || strings.contains(code, "GreetingHolder")
			testing.expectf(t, kept != minify_names, "minify_names=%v left %s", minify_names, code)
		}
		kessel.bundle_destroy(&g)
	}
}
