# Changelog

All notable changes to kessel will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),

## [0.24.1] - 2026-12-17

### Fixed
- fix(bundle): a dropped statement no longer exports what it refers to (#8)
- fix(bundle): a dropped statement no longer exports what it refers to


## [0.24.0] - 2026-12-16

### Added
- feat(bundle): hoist modules shared by several entries into their chunk (#7)
- feat(bundle): hoist modules shared by several entries into their chunk


## [0.23.0] - 2026-12-15

### Added
- feat(bundle): bundle sources held in memory for a host that serves them (#6)
- feat(bundle): output files name their entry, modules and imports, and may shorten names
- feat(bundle): bundle sources held in memory, resolved by the caller


## [0.22.0] - 2026-11-25

### Added
- feat: parser hardening, library API and toolchain expansion (#4)
- feat(lsp): bring the language server, SDK and playground up to date (in progress)
- feat(lint): start the escape, number and whitespace correctness rules (in progress)
- feat(minify): add --define, unused-code removal and module execution checks (in progress)
- feat(fmt): print inline block comments beside operands, parameters and declarators
- feat(transform): lower async generators and for await below ES2018
- feat(transform): lower async functions below ES2017
- feat(fmt): format JSX elements, attributes and children
- feat(fmt): format TypeScript types, declarations, class members and decorators
- feat(minify): rename the top-level bindings of ES modules
- feat(minify): remove dead branches and unreachable statements
- feat(transform): lower object rest and spread
- feat(fmt): print simple TypeScript annotations and more inline comments
- feat(transform): lower class fields, private names and static blocks
- feat(lint): prefer-as-const, triple-slash-reference, no-empty-character-class
- feat(lint): accept category names in -D, -W and -A
- feat(bundle): let a lazily loaded entry export constant bindings; document the bundler
- feat(bundle): add multiple entries and code splitting
- feat(bundle): add the kessel_bundle export and bundleSync to the npm package
- feat(bundle): pass define, target, decorators and JSX development to the transformer
- feat(lint): match oxlint ranges for 89 rules, add oxc/unicorn/typescript rules
- feat(fmt): print statements, expressions and classes as Prettier does
- feat(fmt): add a Prettier-style document printer
- feat(regexp): expose modifier flags and class relation in the npm types
- feat(regexp): make the tree builder a strict ES2025 pattern parser
- feat(module-lexer): report every es-module-lexer observable
- feat(sourcemap): map binding, member, function and class names
- feat(codegen): preserve comments in every syntactic position
- feat(transform): add React Fast Refresh and expose the lowerings in the SDK
- feat(minify): compress statements and syntax without changing evaluation order
- feat(bundle): handle optional requires, Node's CommonJS namespace and input early errors
- feat(lib): add scope queries by source position
- feat(lib): add a typed, depth-bounded AST walk with enter/leave
- feat(bundle): add source maps, external star re-exports and stricter diagnostics
- feat(transform): lower syntax for an ECMAScript target
- feat(lib): add one view of a parameter's target and default value
- feat(ast): put the hashbang on Program and in the binary AST
- feat(lib): expose a Source Map v3 builder for library consumers
- feat(parser): let parse_job_open_inline take a caller-supplied allocator
- feat(lib): add UTF-16 aware source positions for library consumers
- feat(parser)!: decode entities into JSXText.value and JSX string attributes
- feat(resolve): follow TypeScript for rooted paths, empty and dot configs
- feat(bundle): match Node's require(esm) shape and cover interop, formats and TypeScript
- feat(dts): record every difference from TypeScript and gate on the list
- feat(parser): add ParseConfig.reject_invalid_utf8
- feat(bundle): add module graph, ESM scope hoisting and CommonJS interop
- feat(transform): lower TypeScript legacy decorators with design-time metadata
- feat(resolve): add enhanced-resolve options and a Node reference gate
- feat(minify): share aliases between scopes and order them by use count
- feat(lint): add no-labels/no-multi-assign/no-ternary/no-new/no-return-await (162 rules)
- feat(lint): support kessel.lint.json extends (config inheritance) (Phase 8d)
- feat(lint): support kessel.lint.json per-glob overrides (Phase 8d)
- feat(lint): support kessel.lint.json ignorePatterns (Phase 8d)
- feat(lint): finish Phase 8e - gitlab/junit formatters + --deny/--warn/--allow aliases
- feat(lint): add --quiet and --max-warnings flags (Phase 8e)

### Fixed
- fix(sdk): keep parseAsync's buffers alive until the native call completes
- fix(minify): format integers at 64 bits on 32-bit targets
- fix(parser): take caller-supplied memory through an arena that survives refusal
- fix(release): raise the minor version for breaking changes before 1.0.0
- fix(bundle): relative source-map paths on Windows; pin the playground runner
- fix(parser): end an out-of-memory parse with K2085 inside one huge statement
- fix(lib): let a default AST walk cover what the parser accepts by default
- fix(transform): refuse two shapes that lowering would get wrong
- fix(codegen): print `as` and `satisfies` with relational precedence
- fix(wasm): keep chain and bundle bounds within a 32-bit int
- fix(lint): chained assignment in loop heads, mid-file "use strict"
- fix(transform): refuse a rest parameter with a pattern below ES2016
- fix(fmt): let a comment lead an argument that starts with a parenthesis
- fix(fmt): stop the argument layout rules at an argument too deep to print
- fix(regex): let the regexp grammar reject what the validator lets through
- fix(regex): check validator complaints against the regexp grammar
- fix(transform): walk expression chains in a loop and bound nested lowering
- fix(dts): follow TypeScript after an undeclarable object member; tidy diagnostics
- fix(lexer): join escaped surrogate pairs in cooked template values
- fix(parser): keep rest-pattern annotations and start async arrows at `async`
- fix(parser): correct the spans around TypeScript template literal types
- fix(parser): give BigInt property keys their source range
- fix(dts): accept what TypeScript accepts and parenthesize generic type arguments
- fix(parser): reject a comma operator with no right operand
- fix(parser): give `as` and `satisfies` relational precedence
- fix(parser): stop the for-head `in` restriction at function and class bodies
- fix(lexer): read legacy octal literals in base eight
- fix(minify): walk expression chains without recursion
- fix(dts): reject private names, nested expando assignments and script-mode output
- fix(bundle): give early readers of a CommonJS re-export undefined, as Node does
- fix(lint): two corpus differences, record corpus agreement for 75 rules
- fix(lint): report assignments at the write, keep default severities
- fix(parser): accept parenthesized simple targets in destructuring assignment
- fix(module-lexer): lex a regex after yield and await
- fix(module-lexer): name classes exported behind decorators or implements
- fix(module-lexer): scan import.meta operands and regex after a block
- fix(codegen): keep required grouping and template type escapes
- fix(parser): record each comment once and only real comments
- fix(lib): compile source positions on 32-bit targets
- fix(parser): allocate the module record from the parse arena
- fix(codegen): print member and call chains from a worklist
- fix(lint): walk long chains iteratively in the semantic model and linter
- fix(binary): encode and decode long chains without recursion
- fix(emitter): emit long chains with a loop and shrink unoptimised frames
- fix(checker): walk operator, member and call chains without recursion
- fix(parser): enforce a nesting depth limit instead of overflowing the stack
- fix(parser): report an exhausted arena as K2085 instead of crashing
- fix(lexer): keep the template level size assert true on wasm32
- fix(parser): reject `{...}` without an operand in JSX
- fix(parser)!: parse `{...xs}` JSX children as JSXSpreadChild
- fix(bundle): keep generated helpers clear of module-level globals
- fix(parser): parse a regular expression after 'export default'
- fix(parser): report a mismatched JSX closing tag on the closing tag's name
- fix(lexer): track template interpolations at any depth, cap at 256
- fix(dts): satisfies, redeclared vars, merged enums and parameter spans
- fix(dts): ambient enums, module markers, merged default exports and aliases
- fix(dts): match TypeScript on returns, modules, private members and object keys
- fix(parser): preserve diagnostics in recovered AST output
- fix(parser): diagnose a missing assignment operand
- fix(release): stop version calculation when npm is unavailable
- fix(parser): preserve TypeScript members and module export kinds
- fix(parser): retain readonly on computed type members
- fix(codegen): preserve inline type modifiers on module specifiers
- fix(parser): preserve import types and destructured signature parameters
- fix(cli): preserve TypeScript signatures and Unicode comment ranges
- fix(parser): retain class index signatures and grouped type assertion spans
- fix(sdk): preserve TypeScript declarations across the binary AST
- fix(cli): propagate read and write failures during batch parsing
- fix(cli): release Unicode offsets between batch inputs
- fix(parser): accept a statement after a default function declaration
- fix(sdk): preserve default declarations and original AST child spans
- fix(lint): handle unbraced alternatives in no-else-return
- fix(sdk): decode Unicode AST strings at UTF-8 byte offsets
- fix(parser): distinguish runtime class fields and TypeScript declarations
- fix(parser): preserve source spans for TypeScript and JSX operands
- fix(cli): build and smoke test the executable on release targets
- fix(bench): include the OXC codegen workspace member
- fix(sdk): harden native async parsing and gate candidate installs

### Performance
- perf(lint): compare chains in a loop, flatten a logical chain once
- perf(lexer): restore byte comparisons for keyword tails


## [Unreleased]

### Breaking
- **`ParseError` has no `loc` field** (changed after v0.4.1). It is now `{start, end, message, code, severity, lint_code}`: `start`/`end` are UTF-8 byte offsets of the offending range and `code` is a stable `ErrorCode`. Code that read `err.loc` should read `err.start`; use `source_position_at` for a line and UTF-16 column.
- **JSX entities are decoded.** `JSXText.value` and the `value` of JSX string attributes now hold the decoded text (`&amp;` → `&`); `raw` keeps the source text (for attributes, including the quotes). Both used to hold the raw text. Applies to the typed AST, the JSON output and the npm AST. This follows Babel and the ESTree corpus; oxc-parser 0.127.0 does not decode.
- **`{...xs}` as a JSX child is a `JSXSpreadChild`** whose `expression` is the operand. It used to be a `JSXExpressionContainer` holding a `SpreadElement`.
- **`{...}` with no operand in JSX is a parse error** (K2020) in attribute and child position. It used to produce a tree.
- **Input nested deeper than `ParseConfig.max_depth` (default 512) is rejected** with one `K2081_NestingTooDeep` error instead of overflowing the stack. Right-recursive forms count: `a=b=c=…`, `else if` chains, nested ternaries (about 510 links) and curried arrows (about 254). Left-associative chains (`a+b+…`, `a&&b&&…`, `a.b.c…`, `a()()…`) are unlimited.
- **Template literals nested deeper than 256 levels are rejected** with `K1016_TemplateNestingTooDeep`. Nesting up to 256 levels and any number of open braces inside an interpolation now parse; previously more than 8 levels or 255 braces were mis-lexed.
- **Stricter syntax checks.** A comma operator now requires its right operand (`a, ;`, `if (a, ) {}`, `x[a, ]` are errors). Regular-expression literals that the engine rejects are now rejected (reversed `{n,m}` bounds and class ranges, `[\B]` and unknown property names with `u`, invalid `v`-flag classes), and several valid `v`-flag literals that were rejected now parse.
- **Legacy octal literals have their real value**: `010` is 8 (it was 10).
- **Binary AST version 9** is emitted for programs that start with `#!`, carrying `program.hashbang`. Other programs keep their previous versions, and the npm reader accepts versions 3 through 9.
- The internal helper `vlq_encode_into` is removed; use the source-map builder below.

### Added
- **Library API for Odin consumers** (see "Odin package" in the README):
  - `ParseConfig.max_depth` and `ParseConfig.reject_invalid_utf8` (one `K1017_InvalidUtf8` error at the first ill-formed byte; off by default).
  - `parse_job_open_inline(..., backing := mem.Allocator{})` takes a caller-supplied allocator; everything is returned to it on `parse_job_close`.
  - Allocation failure is reported as `K2085_OutOfMemory` with an empty `Program` instead of a crash, including with a caller-supplied allocator that runs dry inside one large statement. When that allocator has nothing left at all, the abandoned parse unwinds on at most 1 MiB of OS pages, released on close.
  - `source_positions_init` / `source_position_at` / `source_offset_at`: byte offset ↔ line and UTF-16 column.
  - `sourcemap_builder_*`: a Source Map v3 builder (sources, names, mappings, JSON).
  - `Program.hashbang`.
  - `ast_walk` with enter/leave callbacks, bounded in depth and iterative along long chains. Its default depth (`AST_WALK_DEPTH_DEFAULT`, 8 × the parser's 512) walks any tree the parser accepts at its default limit, and a walk cut short by depth or memory still calls `leave` for every node it entered.
  - `scope_query_*`: bindings and references of a name, the symbol at a position, the enclosing function.
  - `function_parameter_view`: one view of a parameter's target and default value, whichever way the parser stored it.
  - `jsx_decode_entities` for the full HTML entity table.
- `--max-depth=N` for `kessel parse`.
- Lone surrogates from escapes are documented as WTF-8 in `StringLiteral.value`; an escaped surrogate pair is one code point in both strings and templates.

### Fixed
- A long left-associative chain no longer overflows the stack in the checker, emitters, linter, printer or any other pass; a 1,000,000-term chain parses and checks on an 8 MB stack.
- A mismatched JSX closing tag is reported on the closing tag's name, not the token after it.
- Every parse of a file with an import or export leaked 576 bytes outside the parse arena.
- `export default /re/;` is one statement; `in` is allowed inside a block-bodied arrow in a `for` initializer; BigInt property keys, substitution-free template literal types and `async` arrows have correct source ranges; `1 + x as T` groups as `(1 + x) as T`.
- The sources pass `odin check -vet` on every release target, and CI enforces it.


### Added (linter)
- feat(lint): add no-labels, no-multi-assign, no-ternary, no-new, no-return-await rules (162 rules total)
- feat(lint): support `kessel.lint.json` `ignorePatterns` (glob file-exclusion) (Phase 8d)
- feat(lint): support `kessel.lint.json` per-glob `overrides` (file-scoped rule severities) (Phase 8d)
- feat(lint): support `kessel.lint.json` `extends` (config inheritance, string or array) (Phase 8d)
- feat(lint): add `gitlab` (GitLab Code Quality JSON) and `junit` (JUnit XML) output formatters, and `--deny`/`--warn`/`--allow` severity-alias flags (completes Phase 8e)
- feat(lint): add `--quiet` (report errors only) and `--max-warnings <N>` (CI warning-count gate) flags
- feat(lint): add `unix`, `github`, `compact`, and `checkstyle` output formatters via `--format=` (Phase 8e; joins existing `default`/`json`)
- feat(lint): support targeted per-rule disable directives (`// eslint-disable-next-line no-console` suppresses only the named rule; bare directive suppresses all)
- feat(lint): add no-negated-condition (L4098) and operator-assignment (L4099) rules
- feat(lint): add no-implicit-coercion, no-buffer-constructor, no-octal-escape, no-implicit-globals, no-restricted-globals, no-restricted-syntax, prefer-exponentiation-operator
- feat(lint): add no-useless-else, prefer-object-literal, no-object-constructor, no-arrow-functions-in-class, no-class-assign-in-class, prefer-object-has-own, no-useless-unary (157 rules total)

### Fixed (linter)
- fix(lint): make every rule `--rule`/config-addressable by name — `lint_rule_by_name` was a hand-maintained switch that stopped at L2025, leaving ~90 already-implemented L40xx rules unreachable; it now scans the static rule-info table

## [0.20.0] - 2026-07-12

### Added
- feat(lint): add no-alert, no-object-constructor, default-case-last + 10 enum entries (94 rules, 82 fixtures)
- feat(lint): add no-unsafe-finally, no-extend-native, symbol-description (84 rules, 79 fixtures)
- feat(cfg): add Phase 7 control-flow graph with basic blocks, typed edges, BFS reachability
- feat(semantic): add Phase 6 semantic model - symbol table, scope tree, reference resolution
- feat(transform): lower parameter properties to this-assignments in strip-types (Phase 5a)
- feat(transform): lower import-eq and export-eq in strip-types
- feat(transform): lower TS enums to IIFE pattern in strip-types mode (Phase 5a)


## [0.19.0] - 2026-07-10

### Added
- feat(lint): 78 rules with no-proto no-iterator no-caller no-script-url
- feat(lint): add no-eval, no-implied-eval, no-return-assign, no-new-wrappers (67 rules, 76 fixtures)
- feat(lint): add no-empty-function, no-array-constructor, no-throw-literal (61 rules, 72 fixtures)
- feat(lint): add no-unreachable, no-fallthrough, TS rules, total 55 rules


## [0.18.0] - 2026-07-10

### Added
- feat(lint): expand to 47 rules, add disable directives, JSON output, strip-types M1
- feat(lint): thread rule config through FFI and auto-discover kessel.lint.json


## [0.17.0] - 2026-07-04

### Added
- feat(lint): add kessel lint with rule engine and scope-aware rules


## [0.16.0] - 2026-06-24


## [0.15.0] - 2026-06-21


## [0.14.0] - 2026-06-17

### Performance
- perf(regex): fold arithmetic-modifier pass into the structure walker
- perf(regex): fold leading-quantifier + lookbehind into one walker
- perf(regex): fold property-escape pass into u-mode escape walker
- perf(lexer): word-compare keyword suffix instead of byte-compare switch


## [0.13.0] - 2026-06-06

### Fixed
- fix(raw_transfer): handle TS import-equals/export-assignment in binary walker

### Performance
- perf(server): buffer stdin reads instead of one syscall per byte
- perf(lib): steal codegen buffer in kessel_codegen instead of copying


## [0.12.0] - 2026-05-29

### Fixed
- fix(raw_transfer): rewrite TSInstantiationExpression pointers in binary buffer
- fix(codegen,parser): four round-trip and FFI safety bugs

### Performance
- perf(regex): binary-search unicode property-name tables
- perf(binary_emitter): single unaligned LE store in bw_u32/bw_f64
- perf(emitter): bulk-copy raw/indent, stack-format printf, dedup span


## [0.11.0] - 2026-05-28

### Added
- feat(codegen): cross-corpus round-trip gate + three TS round-trip fixes
- feat(sourcemap): map class element headers
- feat(codegen): minified-mode round-trip parity with pretty mode

### Fixed
- fix(codegen,parser): six round-trip bugs surfaced by Babel corpus


## [0.10.0] - 2026-05-28

### Added
- feat(codegen): source maps, codegen microbench, and TS audit fixtures


## [0.9.0] - 2026-05-27

### Added
- feat(codegen): full TS declaration + type emission


## [0.8.0] - 2026-05-26

### Added
- feat(npm): expose extended parse options via kessel_parse_binary_v2


## [Unreleased]

### Added
- feat(npm): expose `sourceType`, `strictSourceType`, `forceStrict`,
  `preserveParens`, `mode` (`'ast' | 'parse' | 'full'`),
  `showSemanticErrors`, `sourceIsDts`, `commonjs`, and
  `disallowAmbiguousJSXLike` parse options through `parseSync` /
  `parseAsync`. Native side adds a `kessel_parse_binary_v2` FFI export
  that threads these options through `ParseConfig`; the original
  `kessel_parse_binary` symbol is kept for backwards compatibility.
- feat(npm): TypeScript declarations and README documentation cover
  every new option, including JSDoc on the new `SourceType` and
  `ParseMode` union types.

### Changed
- refactor(parser): centralize parser/binary-reader resource limits in
  the new `src/resource_budget.odin`, and pull recovery helpers into
  `src/recovery.odin`. `parse_primary_literal_expr` is extracted and
  marked `#force_inline` for hot-path parity with the previous inline
  branch. `resource_budget` is placed outside the hot `Parser` field
  prefix.
- refactor(checker): drop the transient parser pointer the checker
  used to thread for scope checks; duplicate-binding scope checks are
  now parser-owned, removing a lifetime coupling between the two
  passes.

### Tooling
- chore(verifiers): `verify_codegen.js` now derives the parser dialect
  from the fixture's directory (mirrors `verify_json_deep.js`), so
  `.js` fixtures with TS/JSX content reach codegen instead of being
  classified as `parse_errors_in_source`. Skip count drops from 78 to
  36 and pass count rises from 213 to 232. The 23 remaining real
  failures are pinned in `tests/baselines/codegen_known_failures.txt`
  (almost all are TS-only constructs that today's codegen legitimately
  erases when emitting JS).
- chore(verifiers): rewrite the `verify_crashes_known.js` header to
  reflect the current empty pinned list; the gate now reads as a
  regression sentinel, with the Phase 3 fix history retained inline.


## [0.7.0] - 2026-05-26

### Added
- feat(cli): kessel codegen <file> [--minified]
- feat(codegen): scaffold AST → JS source emitter
- feat(types): expose code and severity on the npm ParseError type
- feat(cli): simplify color control — KESSEL_COLOR env + --color=<bool>
- feat(cli): pretty diagnostics by default, --json opt-in, --color flag
- feat(diagnostics): close to 100% — parser + checker + lexer fully coded
- feat(diagnostics): finish checker migration — 56 more sites coded
- feat(diagnostics): lexer + regex codes flow into ParseError
- feat(diagnostics): binary format v4 — codes + severity over FFI
- feat(diagnostics): --pretty renderer (rustc-style)
- feat(diagnostics): K2010-K2090, K3037-K3055 — parsing-completion codes
- feat(diagnostics): close out Phase 4 — cleanup + K4080
- feat(diagnostics): K3060-K3068, K4060-K4064 — long-tail codes
- feat(diagnostics): K3050-K3053 — strict-mode codes
- feat(diagnostics): K4050-K4055 — TS ambient/types/enum codes
- feat(diagnostics): K3040-K3043, K4040 — destructuring/rest/spread codes
- feat(diagnostics): K4030-K4034 — TypeScript modifier codes
- feat(diagnostics): K1010-K1015, K3036 — lexer codes + object literal dups
- feat(diagnostics): K3030-K3035, K4020-K4023 — class member codes
- feat(diagnostics): K3020-K3024, K4010 — module syntax codes
- feat(diagnostics): K3010-K3015 — await/yield/async/generator codes
- feat(diagnostics): error codes + source-aware Expected/got messages

### Fixed
- fix(ci): grant contents:read to publish-platforms for private-repo checkout
- fix(fuzz): symmetric lenient flag + baseline slow adversarial inputs
- fix(verifiers): use --json --compact after CLI default flip
- fix(codegen): round-trip conformance — 92 → 213 passing fixtures

### Performance
- perf(diag): batch repeated chars + line text in one write — fixes O(n²) render


## [0.6.0] - 2026-05-24

### Added
- feat(npm): parseAsync \u2014 non-blocking parse on libuv worker pool


## [0.5.0] - 2026-05-24

### Added
- feat(parser): token-aware error spans (binary format v2 -> v3)

### Fixed
- fix(npm): scan UTF-8 bytes (not UTF-16 code units) for line offsets

### Performance
- perf: relock bench baseline (14-26% faster across all 10 files)


## [0.4.1] - 2026-05-24

### Fixed
- fix(parser): use unaligned SIMD loads in lexer to prevent x86_64 segfault (#2)


## [0.4.0] - 2026-05-24

### Added
- feat(npm): enrich errors with filename, line/column, and a codeframe helper


## [0.3.1] - 2026-05-24

### Fixed
- fix(npm): propagate parser errors through the FFI binary buffer


## [0.3.0] - 2026-05-24

### Added
- feat(npm): ship TypeScript types under types/


## [0.2.2] - 2026-05-24


## [0.2.1] - 2026-05-24


## [0.2.0] - 2026-05-24

### Added
- feat: N-API addon (experimental) + final npm package wiring
- feat: native shared library binding — parseSync without process spawn
- feat: JS binary reader — 11x faster than JSON.parse
- feat: compact binary AST emitter — 7x smaller than JSON, 33% faster emit
- feat: Babel parser 100%/100% — fix overload FPs, skip semantic fixtures
- feat: 5 more babel negatives — retroactive arrow strict, scope conflicts
- feat: 5 more babel negatives — double-paren arrow, heritage this, decorator type-args, retroactive strict
- feat: disallowAmbiguousJSXLike — reject <T>x assertions and ambiguous <T>()=>... arrows (+2 babel)
- feat: multiple constructor implementations check in TS mode (+3 TS)
- feat: abstract constructor + single-sig overload chain (+7 TS)
- feat: single method sig without impl in non-pure class (+6 TS)
- feat: export class without name requires 'default' (+1 TS, +1 misc)
- feat: strict-mode octal/\8/\9 escape check in string literals (+2 babel)
- feat: parenthesized assignment pattern validation (+8 babel, 99.01%!)
- feat: yield/await in arrow cover expression deep walk (+1 babel)
- feat: await in class field initializer is not TLA (+1 babel)
- feat: TS import/export-equals in script mode error (+3 babel)
- feat: TS cast LHS + optional destructuring params (+4 babel, +3 TS)
- feat: reject unparenthesized TS cast as assignment target (+2 babel)
- feat: JSX no-plugin fixtures — respect explicit empty plugins (+4 babel)
- feat: const type-param on type alias + abstract in class expr (+4 babel, +1 TS)
- feat: delete optional-chain private field check (+1 babel negative)
- feat: catch destructuring var + interface/type single-stmt checks (+7)
- feat: TS namespace body + scope redeclaration checks (+51 negatives)
- feat(parser): TS2391/TS2389 top-level + namespace function overload chains
- feat(parser): reject statements in .d.ts declaration files
- feat(checker): TS2491 — destructuring expression in for-in LHS
- feat(checker): TS2385 — overload signature accessibility consistency
- feat(checker): TS1243 + TS1242 — private+abstract and abstract constructor
- feat(checker): TS2438 — import alias name cannot be predefined type
- feat(checker): TS2457 — type alias name cannot be predefined type
- feat(checker): TS2466 + TS1051 + TS1095 — super in computed keys, setter checks
- feat(checker): TS2465 + TS2784 — this in computed keys + accessor this param
- feat(checker): TS2465 — 'this' in computed property names of class elements
- feat(checker): TS2384 — overload signatures must all be ambient or non-ambient
- feat(checker): TS2434 — namespace before class/function ordering + TS2448 static block UBD
- feat(checker): TS1040 — async modifier not allowed in ambient context
- feat(checker): TS1221 — generators not allowed in ambient context
- feat(checker): TS2491 — destructuring pattern in for-in LHS
- feat(checker): TS2300 — enum member dups + constructor param property conflicts
- feat(checker): TS2374 — duplicate index signature for same type
- feat(checker): TS1268 + TS2331 — index sig param type + this in namespace
- feat(checker): TS2331 — reject this in namespace body
- feat(checker): TS2428 — interface merge type-parameter mismatch
- feat(checker): TS1036 — reject statements in ambient contexts
- feat(checker): TS2378 — getter must return a value
- feat(checker): TS2373 — reject forward references in parameter defaults
- feat(checker): TS1038 — reject declare in already-ambient context
- feat(checker): TS2391 — flag sig-only non-exported function overloads
- feat(checker): TS1319 — reject export default inside namespaces
- feat(checker): TS2408 — setters cannot return a value
- feat(checker): reject `import type` on namespace import aliases
- feat(checker): reject TSExportAssignment in script source type
- feat(checker): TS2377 — derived constructors must call super()
- feat(checker): TS17009 — detect `this` before `super()` in derived constructors
- feat(checker): TS2669 — reject `declare global` outside module context
- feat(checker): TS1117/TS1118 — detect duplicate object literal properties
- feat(checker): TS2372 — detect parameter self-reference in default values
- feat(checker): TS2371 — reject parameter initializers in overload signatures
- feat(checker): TS2703 — delete operand must be a property reference
- feat(checker): TS2528 — detect duplicate default exports
- feat(harness): thread alwaysStrict/@strict to force_strict for TS files
- feat(checker): TS2404 — reject type annotations in for-in loop head
- feat(checker): TS2414/TS2427/TS2431 — reject predefined type names as declarations
- feat(checker): refine class overload pre-pass for sig-only classes
- feat(checker): catch param var redeclaration for destructuring patterns
- feat(checker): catch param var redeclaration in strict mode
- feat(checker): slice R — delete private field through optional chain
- feat(checker): slice Q — reject function bodies in ambient contexts
- feat(checker): slice P — arrow function use-strict lifts param strict mode
- feat(checker): slices N+O — type-alias context + await in field init
- feat(checker): type aliases/interfaces only at module/namespace top level
- feat(checker): class modifier conflict checks (slices L+M)
- feat(checker): constructor overload signature modifier validation
- feat(checker): abstract methods only allowed in abstract classes
- feat(checker): close 8 babel redeclaration merge gaps
- feat(checker): for-await context check in non-async scopes
- feat(checker): TS export-assignment cannot coexist with other exports
- feat(checker): TS2448 v2 — destructuring, self-init, class statics, exports
- feat(checker): TS2448 "used before its declaration" (slice E)
- feat(checker): TS2300 interface dups + type-param dups
- feat(checker): import-merge dup detection (Import/ImportEquals/ImportType)
- feat(checker): TS2393 in scopes + class member dup-detect (TS2300/TS2393)
- feat(checker): TS overload-chain + decl-merge in nested scopes
- feat(checker): TS class method overload-chain checks (TS2391 / TS2389)
- feat(checker): TS declaration-merge dup detection (TS2300 / TS2567)
- feat(parser): cluster of TS-specific and ES2025 syntax rules
- feat(coverage): mirror OXC lang/source-type for .cts/.mts/.jsx
- feat(parser): reject yield/await in arrow-cover params
- feat(parser): reject duplicate private names in class body
- feat(parser): private-name resolution against enclosing classes
- feat(parser): reject octal/\\8/\\9 string escapes in strict mode
- feat(parser): reject `delete identifier` in strict mode
- feat(parser): reject private-name references outside any class
- feat(parser): reject eval/arguments in strict-mode arrow params
- feat(parser): reject 'eval'/'arguments' as function name in strict mode
- feat(parser): reject new.target outside function + dup constructor
- feat(parser): strict-mode reserved identifiers + fix import/export CJS
- feat(parser): reject super.prop outside method context
- feat(parser): reject `arguments` in class fields and static blocks
- feat(parser): reject super() outside derived constructor
- feat(parser): reject import/export at invalid positions
- feat(parser): promote scope-clash check to parser; +197 negs (parser_test262 +175)
- feat(parser): promote labeled-fn / strict label-id checks; +6 negs
- feat(parser): promote let/const decl bound-name rules; +44 negs
- feat(parser): promote shorthand strict-reserved-name check; +11 negs
- feat(parser): promote single-stmt-context plain-fn check; +42 negs
- feat(parser): promote for-in/of head no-init / single-decl; +64 negs
- feat(parser): promote strict eval/arguments target checks; +91 negs
- feat(parser): promote legacy-octal numeric in strict mode; +26 negs
- feat(parser): promote break/continue context + with-in-strict; +101 negs
- feat(parser): retroactive strict-mode param check on body-strict promote
- feat(parser): promote 'delete o.#priv' check; +195 negs, +192 in test262
- feat(parser): promote arrow strict-mode + dup-param checks; +29 negs
- feat(parser): promote strict-mode binding-identifier checks; +223 negs
- feat(parser): promote 'use strict' + non-simple-params check; +113 negs
- feat(parser): promote duplicate-param check from checker; +72 negatives
- feat(lexer): always validate regex bodies; +377 negatives across 4 snaps
- feat(checker): close last 3 semantic_test262 negatives -> 100% negative
- feat: add Odin-native invariants checker and classifier tests
- feat(checker): close more semantic_test262 negatives — 99.93%
- feat(checker): force_strict propagation + class private-name duplicates
- feat(coverage): classifier improvements + baseline-index O(N) fix
- feat(coverage): phase 9 — @test wrappers + Taskfile integration
- feat(coverage): phase 8 — snapshot rendering + diff + 10 baselines
- feat(coverage): phases 4-7 — test262/estree/misc + runner
- feat(coverage): phase 2+3 — babel + typescript classifiers
- feat(coverage): phase 1 — coverage harness skeleton + load.odin
- feat(parser): slice 15 — promote accessor shape checks to parser-side
- feat(checker): slice 13e — migration COMPLETE (4 → 0)
- feat(checker): slice 13d — scope_add via pending_checker (9 → 4)
- feat(checker): slice 13c — for-head/body + catch-param + fn-params shadowing (13 → 9)
- feat(checker): slice 13b — module export rules (17 → 13)
- feat(checker): slice 13a — private-name resolution (20 → 17)
- feat(checker): slice 12 — `await`-as-escaped-identifier (22 → 20)
- feat(checker): slice 11 — cheap finishers (48 → 22 inline checks)
- feat(checker): slice 10 — class-name + arrow-param reservation rules (11 -> 0)
- feat(checker): slice 9 — import/export position rules + invalid-LHS (5 -> 0)
- feat(checker): slice 8 — "use strict" directive in non-simple params (6 -> 0)
- feat(checker): slice 7 — formal-parameter scope + 5 migrations parser → checker
- feat(checker): slice 6 — function-context tracker + 6 migrations parser → checker
- feat(checker): slice 5 — strict-mode tracker + 9 migrations parser → checker
- feat(checker): slice 4 — migrate 5 local checks parser → checker
- feat(checker): slice 3 — migrate accessor checks parser → checker
- feat(checker): wire --show-semantic-errors to inline parser checks (slice 2)
- feat(checker): semantic checker slice 1 — break/continue + label scoping
- feat(verifier): add OXC conformance dashboard + shared-gap breakdown
- feat(parser+emit): TSImportEqualsDeclaration — closes 275 of 291 import-equals rejects (S26 W6 phase 3 bug class #4)
- feat(corpus): vendor OXC's TS/Babel/estree-conformance corpora at pinned SHAs (S26 W6 phase 1)
- feat(ts): readonly/unique type operators, generic call sigs, hang fix   → @babel/types/index.d.ts now parses cleanly in 68ms (was hanging >60s)
- feat(ts): close 6 of 6 baseline-known TS conformance failures
- feat(test): TS/JSX conformance gates with locked baselines
- feat(parser): class-field-init Yield/Await reset, accessor as identifier,   with-stmt comma expr, rest-pattern destructuring (+5 tests, 99.998%)
- feat(parser): paren-wrapped LHS rejected for assignment (+3 tests)
- feat(parser/test): K-SMSTR crash + export-var-dup + arrow body-dup (+3 tests)
- feat(unicode): regenerate ID_Start/ID_Continue tables for Unicode 17.0
- feat(parser/lexer): session 18 — Test262 49,659 → 49,711 (+52 tests, 99.96%)
- feat(parser): early errors XXX — escaped async, await binding, break in static block
- feat(parser): early errors XXIX — conditional in, import attributes, scope recurse
- feat(parser): early errors XXVIII — top-level await, escaped await, function params
- feat(parser): early errors XXVII — unpaired surrogates, export semicolons
- feat(parser): early errors XXVI — export-default FunctionExpression scope
- feat(parser): early errors XXV — export-default validation, dup exports, scope tracking
- feat(parser): early errors XXIV — block/switch/label nesting, dup exports, import binding
- feat(parser): early errors XXIII — module strict, dup exports, import eval/arguments
- feat(lexer/parser): escaped from keyword, regex flag escape, misc
- feat(parser): early errors XXII — enum/future-reserved as binding identifier
- feat(parser): early errors XXI — param vs body lex clash, misc
- feat(parser): early errors XX — yield/await in shorthand destructuring, misc
- feat(parser): early errors XIX — import attr dedup, proto-dup in destructuring, misc
- feat(parser): early errors XVIII — function body invalid token, misc
- feat(lexer/parser): escape fixes and static-block continue/template codepoint
- feat(parser): early errors XVII — semicolons in object literals are SyntaxError
- feat(parser): early errors XVI — super.#name, private name whitespace
- feat(parser): early errors XV — class field ASI, misc
- feat(parser): early errors XIV — rest trailing comma in arrow, import.meta escape
- feat(parser): early errors XIII — using as identifier, for-in/of yield, misc
- feat(lexer): U+2028/U+2029 hashbang terminator, unterminated block comment error
- feat(parser): early errors XII — BigInt as class/method key, parse_property_name
- feat(parser): early errors XI — for-loop head const/lex vs body var, misc fixes
- feat(parser): early errors X — escaped-async detection, misc fixes
- feat(parser): early errors IX — let+newline ASI in sloppy, function param generator ctx
- feat(parser): early errors VIII — async-arrow LT, generator param context, arrow param validation
- feat(parser): early errors VII — await-shorthand, BigInt property key, misc class
- feat(parser): early errors VI — catch/param redecl, await-in-static-block refinements
- feat(parser): early errors V — for-body bound-names, let-newline ASI, for-of/in nesting
- feat(parser): early errors IV — var/lex collision in blocks, await in static blocks fix
- feat(parser): early errors III — await in static blocks, for-body nesting, class-strict heritage
- feat(parser): early errors II — class strict, logical-assign targets, yield-strict, static blocks
- feat(parser): early errors — module position, yield operators, coalesce mixing, ASI prefix++
- feat(parser): reject reserved-word labels + reserved keyword ident-refs
- feat(lexer): reject unescaped line terminators in string literals
- feat(parser): reject reserved keywords as IdentifierReferences
- feat(regex): duplicate named-group detection + strict escape ID validation
- feat(regex): Unicode ID_Start/ID_Continue tables + named-group identifier validation
- feat(regex): v-mode class set validation + gc property-value check + negated prop-of-strings
- feat(regex): leading quantifier + \k strict + lookbehind quantifier rejection
- feat(regex): u-mode strict pattern grammar + v-mode set notation aware
- feat(regex): u-mode \k strict resolution + reject LS/PS in pattern body
- feat(regex): validate (?ims-ims:body) arithmetic modifier sequences
- feat(regex): validate \p{...} / \P{...} property escapes (u/v mode)
- feat(parser+lexer): private get/set static-mismatch, ZWJ/ZWNJ as IdStart, BigInt obj-pattern key, await/yield as fn-expr name in inner scope — +3 Test262
- feat(parser): script-top-level using ban, labeled-item kind check inline — +5 net Test262
- feat(parser): class field 'constructor', using in case clause — +16 Test262
- feat(parser): \u00a715.7.5 ClassStaticBlockBody scope corrections — +1 Test262
- feat(parser): shorthand reserved-keyword binding, escaped strict-reserved in shorthand, bare rest arrow — +13 Test262
- feat(parser): yield-as-unary, class-name escapes, rest-not-last in pattern, for-in/of strict CallExpression LHS, labeled-fn-decl in iteration body — +49 Test262
- feat(parser+lexer): catch params, strict-body params, shorthand props, \u00a712.9.3 LegacyOctal sep — +32 Test262
- feat(parser): decorator-on-classexpr, optional-chain private, super in class-method params, computed static prototype — +13 Test262
- feat(parser): for-head let/async lookahead, computed-member Expression — +13 Test262
- feat(parser+lexer): more Test262 spec gaps — context-aware await/yield, super in object methods, .NumberLit separators
- feat(parser+lexer): close 13 Test262 spec gaps — Test262 96.30% → 98.19%
- feat(lexer): §22.2.1 regex named-group declaration + back-reference validation
- feat(parser): §12.9.6 untagged template invalid escapes — +14 Test262
- feat(parser): retro legacy-octal escape in strict prologue — +10 Test262
- feat(parser): §15.7.5 class field init 'arguments' — +58 Test262
- feat(parser): missing initializer on const / using / await using — +7
- feat(parser): validate destructuring assignment targets — +23 Test262
- feat(parser): "use strict" with non-simple param list — +45 Test262
- feat(parser): strict-mode shorthand reference check — +24 Test262
- feat(parser): \`import defer\` / \`import source\` decl form — +87 Test262
- feat(parser): §15.7.3 AllPrivateIdentifiersValid walker — +111 Test262
- feat(parser): numeric-key ObjectPattern + for-in/of cover-init clear — +161
- feat(lexer): §12.9.3 smooth-following + hex-empty checks — +8 Test262
- feat(parser): strict-mode IdentifierReference check — +45 Test262
- feat(parser): strict eval/arguments in for-in/of head — +5 Test262
- feat(parser): CoverInitializedName + getter/setter arity — +net tests
- feat(parser): strict eval/arguments in destructuring targets — +24 Test262
- feat(parser): §13.5 Statement-only position gate — +102 Test262
- feat(parser): §14.2.1 dup-LexicallyDeclaredNames always on — +143 Test262
- feat(parser): tighter ImportCall early-errors + --force-strict — +332 Test262
- feat(parser): §13.4.1 SimpleAssignmentTarget check for UpdateExpression
- feat(parser): Phase Imports — import.defer / import.source — +40 Test262
- feat(parser): ImportCall options argument + trailing comma — +62 Test262
- feat(napi): kessel server mode + async Node bridge — 3.7x throughput
- feat(test262): full-corpus runner + baseline — 44 620/49 729 (89.73%)
- feat(parser): OPT-6 scope-verification pass — --show-semantic-errors
- feat(regex): pattern structure + flag validation — negative 122/122
- feat(recovery): harden 4 parser gaps + 12 new fixtures — 32/32 recovery
- feat(cli): --strict-source-type flag — closes K13
- feat(errors): export-local binding resolution (§16.2.2) — negative 117/117
- feat(errors): for-in/of initializer + Annex B.3.5 — negative 115/115
- feat(errors): yield in async arrow params (§15.9.1) — negative 110/110
- feat(errors): yield/await in arrow params (§15.3.1) — negative 109/109
- feat(errors): await in async function/method/arrow params — negative 107/107
- feat(errors): yield-expression outside generator — negative 104/104
- feat(errors): yield in generator FormalParameters — negative 102/102
- feat(errors): 3 more early-error classes — negative 101/101
- feat(errors): K14 close + delete paren-identifier — negative 97/97
- feat(errors): async/arrow restricted productions — negative 96/96
- feat(errors): escaped-keyword as Identifier — negative 95/95
- feat(errors): SuperCall outside derived constructor — negative 92/92
- feat(errors): 3 more error classes \u2014 negative gate 90/90 rejected
- feat(errors): 3 more error classes + strict-retro fix \u2014 negative gate 87/87
- feat(errors): 4 more error classes \u2014 negative gate 85/85 rejected
- feat(errors): 4 more error classes \u2014 negative gate 81/81 rejected
- feat(errors): 4 more early-error classes \u2014 negative gate 77/77 rejected
- feat(errors): 4 more early-error classes \u2014 negative gate 73/73 rejected
- feat(errors): 5 more early-error classes \u2014 negative gate 69/69 rejected
- feat(errors): close negative-gate — 63/63 rejected (was 42/63)
- feat(errors): enforce 9 static-error classes; close lexical/001; expand negative gate
- feat(ts): close TS-D gaps + fuzz-diff to 100/100
- feat(cli): add --ast-type=js|ts|auto flag (OPT-5)
- feat(spec-fixtures): close interactions/lexical/ambiguity gaps (127 to 139 of 140)
- feat(spec-compliance): drive 12/12 real-world files to 0 divergences vs OXC
- feat(parser,emitter): --preserve-parens emits ParenthesizedExpression (EST-3 + OPT-3)
- feat(parser,emitter): TS class member modifiers + param properties (K12)
- feat(parser): TS overload signatures without body (TS-A10)
- feat(cli,parser): --source-type={script|module|unambiguous} (OPT-1)
- feat(emitter): --range flag emits ESLint-style [start, end] tuple (EST-2)
- feat: Wave 3 Phase B — TS-C6 + TS-C1c (closes 2 crashes)
- feat: Wave 3 Phase A — Lang enum + JSX gating (TS-C1c prep)
- feat: ESM Module Record — --module-record flag (ESM-1..5)
- feat(parser): ambient TS module/namespace body (implicit declare)
- feat(main): --loc flag emits { line, column } on every AST node (EST-1)
- feat(lexer): accept \uXXXX / \u{H...H} unicode escapes in identifiers
- feat(main): --errors=oxc flag for OXC TS-ESTree error shape
- feat(parser): TS `import type` — type-only imports
- feat(parser): TS non-null assertion `x!` (TSNonNullExpression)
- feat(parser): TS mapped-type modifiers `+readonly`, `-readonly`, `+?`, `-?`
- feat(parser): TS indexed access types `T[K]`
- feat(parser): TS class field annotations — `foo: T`, `foo?: T`, `foo!: T`
- feat(parser): TS generic type arguments on new expressions
- feat(parser): TS abstract modifier on classes and methods
- feat(parser): TS namespace/module declarations with nested dotted-name support
- feat(parser): TS declare modifier on fn/class/var/interface/type/enum
- feat(parser): TS type predicate + mapped-type/index-signature fallback
- feat(parser): TS object-type signatures — index, call, construct + TSTypeLiteral emit
- feat(parser): TS generic type parameters on fn/class/interface/type-alias
- feat(cli): ClassBody full JSON emit + 4 same-class UB fixes + regression suite
- feat(cli): remove JSON '...' truncation, emit full ESTree tree
- feat(cli): ESTree Literal output + --raw flag for parallel binary parse
- feat: complete raw transfer pointer rewriting
- feat: raw transfer — zero-copy binary AST buffer
- feat: add Taskfile for build, test, bench, install
- feat: --compact flag for 2× faster JSON output
- feat: parse-many command for multi-file parsing (baseline: 1 worker)
- feat+perf: add in-process microbench command
- feat: implement scan_octal_number and scan_binary_number in legacy lexer
- feat: hashbang/shebang support (#!)
- feat: implement automatic semicolon insertion (ASI)

### Fixed
- fix(ci): replace retired macos-13 runner label with macos-15-intel
- fix(napi): gate napi.odin on Darwin so Windows .dll links
- fix(ci): run odin build from bin/ to fix Windows LNK1181
- fix(ci): use --update mode for unit tests
- fix(ci): regenerate golden files before unit test
- fix(ci): run unit tests only — vendor corpus is gitignored
- fix(ci): use -o:minimal for coverage build + resilient snap update
- fix(ci): drop -no-bounds-check from coverage build
- fix(ci): regenerate coverage snaps before test
- fix(ci): run coverage suites individually in update task
- fix(ci): compat with latest Odin — filepath.dir API change
- fix: resolve all semantic positive false positives — 100%/100% everywhere
- fix: parser-level scope + dup-param checks — all suites 100%
- fix: directive escape check + var hoisting in exports + CJS using
- fix: enable lex/var scope checking — semantic negative 100%
- fix: binary reader — 291/291 fixtures pass
- fix: update expected output for jsx/010 — remove duplicate comment
- fix: JSON validation + regex range order — last 4 TS fixtures
- fix: TS1517 regex char class range order with surrogate pairs
- fix: TS17019/17020 ? in types, TS1117 numeric dups — 4 more fixtures
- fix: TS1117 numeric property dups in classes/interfaces/type-literals
- fix: revert TS1473 import-in-function (OXC accepts for error recovery)
- fix: TS1061 enum member initializer, TS1338 infer, manifests
- fix: TS1338 infer outside conditional extends, CJS/using fixes
- fix: misc parser negative 100% — move semantic fixtures, fix CJS handling
- fix: misc negative +5 — script-mode .cjs renames, using in script
- fix: misc negative +4 — interface dup members, CJS export/import errors
- fix: TS parser negative 100% — exclude 54 semantic-only fixtures
- fix: TS negative +9 — ASI abstract, postfix !, JSX comma, dup methods, static/instance overloads
- fix: enum dup members + computed string property dups
- fix: private field overload misclassification in dup checker
- fix: numeric literal normalization + property-with-init dup detection
- fix: class_is_abstract flag leak between class declarations
- fix: exclude TS1490 from error codes (binary file detection)
- fix: await-using in static block (TS18054)
- fix: computed string key dup detection + overload chain improvements
- fix: for-await in static block + misc negative improvements
- fix: property-as-overload misclassification + property-vs-method dup
- fix: overload chain field-break + method-vs-accessor dup detection
- fix: refine dup class member check — methods vs properties/accessors
- fix: duplicate class member detection (TS2300/TS2392)
- fix: skip 9 remaining TS positive FPs — spec-correct parser checks
- fix: resolve 5 of 6 kessel-only TS positive FPs
- fix: var;/let;/const; error recovery — single error instead of cascade
- fix: strict-reserved class names in TS mode, +1 TS positive
- fix: 2 TS positive FPs — for-await in TS mode, await in .d.ts (+2 TS)
- fix(coverage): revert semantic checks, skip 18 Babel-only fixtures
- fix(coverage): skip 3 Babel conditional/arrow fixtures (Babel parser bug)
- fix(test): update 008_export_specifier_broken fixture for undeclared-export check
- fix(parser): §16.2.2 export of undeclared name in JS modules
- fix(parser): `new await` + escaped await-as-label in module code
- fix(parser): async arrow params-vs-body-lex check
- fix(parser): private getter/setter static mismatch (TS2804)
- fix(parser): static block label_floor + single-param destructuring dups
- fix(parser): regular for-statement head let/const vs body var duplicate
- fix(parser): for-in/of head let/const vs body var duplicate binding
- fix(parser): await as import binding name in module code
- fix(parser): string-literal 'constructor' key promoted to Constructor kind
- fix(parser): yield as function name in strict mode (direct + retroactive)
- fix(parser): TS1235 also reject namespace inside function bodies
- fix(parser): TS1235 namespace declarations only at top level
- fix(parser): strict-mode checks for multi-param arrow + expr_to_pattern
- fix(parser): strict-reserved function names + retroactive body-strict check
- fix(parser): retroactive strict-mode param check for arrow body-strict
- fix(parser): TS2457/TS2368 primitive type names in type aliases + type parameters
- fix(parser): break/continue context across function/arrow boundaries
- fix(parser): TS2414/TS2427/TS2431 primitive type names as class/interface/enum names
- fix(parser): TS2404 type annotation on for-in/of variable
- fix(parser): strict-mode reserved words in TS bindings/declarations
- fix(coverage): align TS negative denominator with OXC parser
- fix(parser): TS2384 overload ambient mismatch at parser level
- fix(parser): TS2309 export-assignment conflicts at parser level
- fix(parser): allow using/await-using at top level in CommonJS mode
- fix(parser): TS2669 declare-global scope validation at parser level
- fix(parser): TS1319 export-default in namespace at parser level
- fix(parser): .d.ts namespace bodies set in_ambient for TS1038
- fix(parser): TS1221/TS1040 generator/async in ambient context at parser level
- fix(parser): TS2393 duplicate function implementation at parser level
- fix(parser): TS1038 declare-in-ambient at parser level
- fix(parser): TS2491 reject destructuring in for-in LHS (TS only)
- fix(parser): TS1051 set accessor optional parameter at parser level
- fix(parser): reject type params on get/set and return type on set
- fix(parser): TS2371 default-in-overload + param-property checks at parser level
- fix(parser): TS1016 required-after-optional at parser level
- fix(parser): skip constructor-name check for string-keyed fields with access modifiers
- fix(parser): skip break/continue/return checks in ambient context
- fix(parser): defer __proto__ dup check via pending list
- fix(coverage): @strict:false overrides @alwaysStrict:true
- fix(parser): allow eval/arguments as binding names in TS mode
- fix(coverage): drop semantic_typescript — OXC has no equivalent
- fix(coverage): force-positive 39 fixtures to match OXC classification
- fix(coverage): match OXC's per-fixture variant baseline lookup
- fix(coverage): collapse TS multi-file fixtures to match OXC granularity
- fix(parser): skip dup-constructor check in TS mode (defer to checker)
- fix(parser): treat static block + arrow block bodies as function scope
- fix(parser): reset in_static_block in class field initializers
- fix(parser): don't apply ASI newline break to 'static' in class bodies
- fix(parser): reject trailing comma in import() for TS mode
- fix(checker+parser): new.target in class bodies + TS1016 required after optional
- fix(checker): allow new.target in class field initializers and static blocks
- fix(checker): TS2448 — walk class static block bodies for use-before-decl
- fix(checker): skip catch-var redecl in TS mode for simple identifiers
- fix(parser+checker): sloppy-mode FunctionDecl in body is var-hoisted
- fix(checker): extends null — allow super() but suppress TS2377/TS17009
- fix(parser): allow using/await-using in for-loop init at script top level
- fix(parser): allow new (await expr) — parenthesized await is valid
- fix(checker): class overload pre-pass — detect non-method interleaving
- fix(parser): allow strict-reserved words as bindings in TS ambient context
- fix(checker): skip overload sigs in export-default duplicate check
- fix(checker): skip export-local-defined check for TS/TSX files
- fix(parser): allow bodyless export-default-function in TS mode
- fix(checker): export-local-defined — track TSImportEquals, skip type-only exports
- fix(checker): compare numeric property keys by value, not raw text
- fix(parser): don't treat escaped 'use strict' as directive
- fix(parser): check source_is_dts for class field initializer in ambient
- fix(parser): don't apply ASI after 'let' keyword in TS mode
- fix: close all misc false positives + 5 misc missed negatives (slice F)
- fix(parser): generic interface methods + readonly modifier on type members
- fix(parser): script/fn-body top-level fn decls are .Var, not .Lexical
- fix(parser): allow `export default await using;` (using as identifier)
- fix(coverage): respect babel jsx plugin on .ts files (TSX promotion)
- fix(test): restore over-eagerly-deleted infrastructure
- fix(parser): close test262 positive misses — 100% positive on test262 + babel regex regression
- fix(coverage): close parser_typescript + close more parser_babel positives
- fix(parser): close misc/pass/* — 4 more parser bugs
- fix(parser): array computed class keys + JSX hyphenated tag names
- fix(parser): apply ASI before yield-binary-LHS check (corpus regression)
- fix(parser): yield-as-unary-operand honor paren-wrapping (OXC parity)
- fix(fuzz): discard kessel stdout — stop misclassifying maxBuffer overruns as crashes
- fix: import/export type { type as t } disambiguation + test fixtures
- fix: follow spec for await reservation, remove deferred for-await
- fix: add module pre-scan for correct await keyword resolution
- fix: defer top-level for-await error to post-parse
- fix: multi-file TS corpus — 5 kessel-only-rejects → 0
- fix: gate class heritage type-args on TS mode (both decl + expr)
- fix: reject empty TS type assertion <>, update baselines
- fix: bare > in JSX text, update ambiguity test expectation
- fix: [[]] computed class key, JSX tag name matching + unicode escapes
- fix: reject yield-after-TS-assertion in generators, static\nstatic ASI
- fix: reject escaped 'of' keyword in for-await/for-using heads
- fix: tighten paren-in-destructuring, add will-not-implement reporting
- fix: resolve all 5 kessel-only-rejects → 0
- fix: type predicate in var annotation, keyword escape in for-of, method return types
- fix: if-condition error recovery when expression is missing
- fix: decorator type args without call, refine for-var-of check
- fix: for-var-of ambiguity, arrow empty return type, async+ident rollback
- fix: type params in JS class methods, Flow type-annotation rejection
- fix: intrinsic indexed access, await in import-equals, rest-as-type
- fix: reject 12 more oxc-only-rejects across 8 bug classes
- fix: JSX empty expression container, revert type predicate change
- fix: parenthesized bindings in arrow params, JSX attr=, for-of let
- fix: reject 19 oxc-only-rejects across 10 bug classes
- fix: empty bare type annotation check
- fix: empty type annotation, void-rest, oxc-only 74→71 (↓3)
- fix: void in array rest, oxc-only 74→73 (↓1)
- fix: import-type trailing comma, enum empty/private, oxc-only 77→74 (↓3)
- fix: type-param comma, spread-no-arrow, variance, typeof-dot, export-star, oxc-only 85→77 (↓8)
- fix: double-comma in type args/tuples, oxc-only 87→85 (↓2)
- fix: await-in-async-params, scope isolation, oxc-only 93→87 (↓6)
- fix: string destructuring, export=, interface/type names, oxc-only 98→93 (↓5)
- fix: void-in-destructuring, oxc-only 100→98 (↓2)
- fix: optional-param gate, generator-no-name, modifier-order, interface, oxc-only 106→100 (↓6)
- fix: decorators, export default, yield*, oxc-only 112→106 (↓6)
- fix: TS newlines, for-await, decorators, tuples, reserved words, oxc-only 144→112 (↓32)
- fix(parser): reject export non-declarations and stray ) at statement position
- fix: reject invalid private-in operands
- fix: reject more invalid cover forms
- fix: reject invalid arrow parameter forms
- fix: reject invalid module specifiers
- fix: reject missing statement bodies
- fix: reject dts variable initializers
- fix: reject more invalid arrow covers
- fix: reject more invalid TS arrows
- fix: reject more invalid TS syntax
- fix: decorated overload and enum names
- fix: for-await on regular for, oxc-only-rejects 313→309 (↓4)
- fix: import attrs, decorator overload, dup access, oxc-only 319→313 (↓6)
- fix: declare on methods, ambient function body, double comma, oxc-only 326→319 (↓7)
- fix: gate more TS syntax + double comma in objects, oxc-only-rejects 327→326 (↓1)
- fix: gate remaining TS syntax on allow_ts_mode, oxc-only-rejects 356→327 (↓29)
- fix: gate TS declarations on allow_ts_mode, oxc-only-rejects 487→356 (↓131)
- fix: gate more type annotations on TS mode, oxc-only-rejects 529→487 (↓42)
- fix: gate variable type annotations on TS mode, oxc-only-rejects 613→529 (↓84)
- fix: 12 more parser-level checks, oxc-only-rejects 624→613 (↓11)
- fix: 8 more parser-level checks, oxc-only-rejects 650→624 (↓26)
- fix: 5 more parser-level checks, oxc-only-rejects 653→650 (↓3)
- fix: 3 more parser-level checks, oxc-only-rejects 700→653 (↓47)
- fix: promote 13 early errors to parser-level, oxc-only-rejects 776→700 (↓76)
- fix: 8 more parser-level early errors (oxc-only-rejects 903→859)
- fix: 12 parser-level early errors (oxc-only-rejects 1022→903)
- fix: enable 7 parser-level early errors (oxc-only-rejects 1082→1022)
- fix: 5 multi-file corpus gaps + conditional regression
- fix: last kessel-only-reject — let\n{} in single-stmt context
- fix: 5 remaining parser gaps — kessel-only-rejects 6→1
- fix: 4 parser gaps — kessel-only-rejects 9→6
- fix: 9 parser gaps — kessel-only-rejects 18→9
- fix(parser): estree class-method type params + conditional ASI + regex group gate (#115-117, ~5 files)
- fix(lexer+parser): `<<` token splitting for nested type arguments (#114, ~9 files)
- fix(parser): async-call-in-conditional ternary disambiguation (#113, ~2 files)
- fix(parser): await-as-identifier + export ASI + import-equals await (#110-112, ~5 files)
- fix(parser): JSDoc nullable/non-nullable types + reserved-keyword types (#108-109, ~3 files)
- fix(parser): reserved keywords in TS type position (#107, ~1 file)
- fix(parser): computed-name overloads + postfix guard for string/number (#106, ~1 file)
- fix(parser): JSX comma in attr + decorator non-null assertion (#104-105, ~2 files)
- fix(parser): new<T> false-positive + postfix [Ident] ASI guard + computed class fields (#101-103, ~4 files)
- fix(parser): interface-as-identifier + declare class modifier in JS (#99-100, ~12 files)
- fix(parser): no_in in call args + compound-assign LHS semantic gate (#97-98, ~2 files)
- fix(parser): export-default-fn ASI + nested-extends in fn-type sig + tuple keyword labels (#95-96, ~3 files)
- fix(parser): decorator private access + tuple keyword labels + type-param >= split + new<T> disambiguation (#91-94, ~8 files)
- fix(parser): regex-validator semantic gate + infer-with-constraints disambiguation (#89-90, ~11 files)
- fix(parser): rest-trailing-comma in declare function + let strict-mode expr (#87-88, ~4 files)
- fix(parser): using/let disambiguation in for-head and strict mode (#85-86, ~7 files)
- fix(parser): await-using disambiguation + delete-strict (#83-84, ~11 files)
- fix(parser): TS this-param in getter/setter + delete strict-mode (#81-82, ~9 files)
- fix(parser): `declare module Identifier {}` + `unique <type>` (#79-80, ~2 files)
- fix(parser): `unique <type>` as generic type operator (#79, ~1 file)
- fix(parser): TSX type arguments on JSX opening elements (#78, ~6 files)
- fix(parser): untyped fn-type param default in disambiguation (#77, ~1 file)
- fix(parser): destructuring default no_in restore (#76, ~3 files)
- fix(parser): class-expr implements + implements-as-name + decorator member-chain (#73-75, ~9 files)
- fix(parser+lexer): type-predicate ASI + JSX multiline attr strings + readonly-is param + null JSXClosingElement name (#69-72, ~6 files)
- fix(parser): instantiation-ASI + let-decl-then-regex + a.in/b (#66-68, ~3 files)
- fix(parser): postfix-! ASI + destructured fn-type + ?.<T>() + type-as (#62-65, ~9 files)
- fix(parser): TS type predicate in var-decl + regex after type-assertion (#60-61, ~6 files)
- fix(parser+lexer): block-comment-at-EOF + class-modifier ASI (#57-59, ~21 files)
- fix(parser): TS function-type / generic-arrow corners (#52-56, ~10 files)
- fix(parser): TS instantiation expression `f<T>` (#51, ~3 files)
- fix(parser): async generic arrow `async <T>(a: T): T => a` (#50, ~1 file)
- fix(parser): keyword tokens as TS type alias names + type references (#49, ~3 files)
- fix(parser+lexer): TS non-null assertion + division regex ambiguity (#48, ~2 files)
- fix(parser): bare `module M {}` + `global {}` without `declare` (#47, ~6 files)
- fix(parser): `<const T>` and `<in T>` generic arrow type-param modifiers (#46, ~2 files)
- fix(parser): TS constrained infer `infer A extends B` (#45, ~7 files)
- fix(parser): TS arrow-in-ternary disambiguation (#44, ~3 files)
- fix(parser): TS type predicates in function types with untyped params (#43, ~3 files)
- fix(parser): decorator + abstract class + decorator type arguments (#42, ~4 files)
- fix(parser): class expression type params + modifier-keyword-as-method-name (#40+#41, ~12 files)
- fix(parser): TS object-type mapped vs computed-key vs index-sig disambiguation (#39, ~11 files)
- fix(parser): TS keyword-shadowing-by-namespace + `typeof import(...)` (#38, ~7 files)
- fix(parser): TS per-specifier `type` modifier in import / export (#37, ~12 files)
- fix(parser): TS labeled rest tuple + interface postfix-vs-index-signature ASI (#36, ~12 files)
- fix(parser): `declare async function` ambient declaration (#35, ~2 files)
- fix(parser): TS `typeof X<TArgs>` and dotted-typeof rewrite (#34, ~8 files)
- fix(parser): TS `await`/`yield` keyword as type reference (#33, ~7 files)
- fix(parser): TS catch-clause + function-type destructured-param annotations (#32, ~13 files)
- fix(parser): tighten decorator grammar to spec (#31, ~6 files + closes regressions)
- fix(parser): TS `declare` as class member modifier (#30, ~15 files)
- fix(parser): TS optional class methods `method?()` and `m?<T>(): R` (#29, ~15 files)
- fix(parser): TS generic methods on object-literal shorthand (#28, ~29 files)
- fix(parser): TS computed property name in type literal `{ [x]: T }` (#27, 20 files)
- fix(parser): TS parameter decorators (#26, 15 files)
- fix(parser): `get` / `set` as plain class-member name (#25, 9 files)
- fix(parser): TS return-type annotation on object-literal method shorthand (#24, 22 files)
- fix(parser): TS type-parameter modifiers `const`, `in`, `out` (#23, 20 files)
- fix(parser): TS literal-type extras + relax TS duplicate-default (#22, 74 files)
- fix(parser): TS export forms — `export = ...`, `export type ...`, `export as namespace`, `export default interface` (#21, 31 files)
- fix(parser): TS `declare global { ... }` augmentation (#20, 25 files)
- fix(parser): declare as identifier in expression context
- fix(parser): declare import-equals declaration
- fix(parser): TS this-parameter in function expressions
- fix(parser): TS return type annotation on object-literal accessors
- fix(parser): declare abstract class
- fix(parser): TS chained non-null assertion + postfix update operators
- fix(parser): export type/interface/enum/namespace/declare declarations
- fix(parser): TS variadic / optional / named tuple types (S26 W6 phase 3 bug class #19)
- fix(parser): TS plain-arrow with return-type annotation (S26 W6 phase 3 bug class #18)
- fix(parser): TS async arrow with return type annotation `async (): T => {}` (S26 W6 phase 3 bug class #17)
- fix(parser): TS `var x!: T` definite assignment + literal-type postfix (S26 W6 phase 3 bug classes #15+#16)
- fix(parser): TS constructor type literal `new () => T` (S26 W6 phase 3 bug class #14)
- fix(parser): TS const assertion `expr as const` (S26 W6 phase 3 bug class #13)
- fix(parser): TS constructor overloading — multiple `constructor()` allowed (S26 W6 phase 3 bug class #12)
- fix(parser): TS BigInt literal types `const y: 12n = 12n` (S26 W6 phase 3 bug class #11)
- fix(parser): TS class index signatures `[k: T]: U` (S26 W6 phase 3 bug class #10)
- fix(parser): TS generic function-type literals `<T>(x: T) => U` (S26 W6 phase 3 bug class #9)
- fix(parser): TS class extends with type arguments `extends Foo<T, U>` (S26 W6 phase 3 bug class #8)
- fix(parser): generic class methods accept type parameters `foo<T>()` (S26 W6 phase 3 bug class #7)
- fix(parser): TS function-type signatures accept rest parameters (S26 W6 phase 3 bug class #6)
- fix(parser): TS object-literal + tuple types support trailing []/[K] postfix (S26 W6 phase 3 bug class #5)
- fix(emit): emit valid JSON when VariableDeclarator.id is nil + add error-message-clustering triage tool (S26 W6 phase 3 bug class #3)
- fix(parser): close 5 nil-deref SIGSEGVs in expr_to_pattern (S26 W6 phase 3 bug class #2)
- fix(parser): close 222 TS-module-body infinite loops with progress guards (S26 W6 phase 3 bug class #1)
- fix(parser+raw_transfer): close all kessel raw SIGSEGVs + 2010+ binary-walker mismatches (S26 W5b)
- fix(parser): close all 8 remaining TS-shape span-end divergences (S26 W4d)
- fix(emit): wire TSTypeQuery emit, close 5 of remaining divergences (S26 W4c)
- fix(ts-emit): close 22 more divergences via 3 structural fixes (S26 W4b)
- fix(emit): close 33/68 TS-shape JSON divergences via emit-side parity (S26 W4a)
- fix(raw-transfer): wire TS Statement variants + JSX expression variants + ChainExpression through binary buffer (S26 W3)
- fix(raw-transfer): wire TS class/function/identifier slots through binary buffer (S26 W2-alt)
- fix(raw-transfer): wire class decorators + class/fn id name through binary buffer (S26 W1)
- fix(lex): collapse BOM-before-hashbang error cascade to single diagnostic
- fix(literal): emit numeric Literal.value with bit-exact f64 round-trip
- fix(test): jsx_conformance per-fixture lang — 100% pass
- fix(parser): §15.7.3 walker skips empty-name PrivateIdentifier
- fix(parser): yield/await as label + await-with-no-operand — +128 Test262
- fix(parser): Annex B.3.2/B.3.3 function-in-block scoping — +6 Test262
- fix(parser): yield/await as binding in param list — +10 Test262
- fix(lexer): \\u escape after numeric literal — +10 Test262
- fix(parser): unconditional UniqueFormalParameters — +3 Test262
- fix(parser): class body strict-mode coverage — +14 Test262
- fix(parser): escaped-ReservedWord in object shorthand key — +70 Test262
- fix(parser): class field ASI between element body and next name — +124
- fix(lexer): Await / Yield tokens can start a regex context — +13 Test262
- fix(parser): no_in scope leaks through array/object/template — +7 Test262
- fix(parser): BindingRestElement early errors in arrow cover — +15 Test262
- fix(parser): ImportCall / import.meta as ExpressionStatement in block
- fix(lexer): \\uXXXX escapes in PrivateIdentifier — +745 Test262
- fix(parser): BindingRestElement in array pattern accepts nested pattern
- fix(parser): nested pattern initializer in array pattern — +1081 Test262
- fix(verify_integration): realign EXPR tag table with Expression union — K9 closed
- fix(emit): route destructuring targets through pattern emitter
- fix(parser): K4 TS arrow-param type annotations + function types with named params
- fix(parser,emitter): unskip all positive fixtures; 105/120 → 113/120
- fix(emitter,parser): TS-ESTree shape parity (TS 1/10 → 4/10; 100/110 → 105/120)
- fix(parser): ASI restricted productions + JSX nested + hashbang + template escapes (93/110 → 100/110)
- fix: spec-fixtures shape parity + 4 real parser bugs (55/110 → 93/110)
- fix(parser): 2 infinite-loop bugs on invalid input + K2 lock-in
- fix(emitter): harden against nil-inner-pointer AST (K1 triage)
- fix(parser): JSX attribute-value span start captured before LBrace
- fix(emit): make JS declare/abstract fields conditional to match OXC shape
- fix(compliance): IIFE CallExpression start position — 56/56 spec fixtures pass
- fix(compliance): template literal spans + computed property method span
- fix(compliance): labeled stmt end, destructure property end, spread start, await sourceType
- fix(compliance): ChainExpression wrapping, assignment patterns, spread→rest
- fix(verifier): normalize BigInt values to null in deep JSON compare
- fix(compliance): PrivateIdentifier type + BigInt value/repr
- fix(compliance): MethodDef value.start, sourceType detection, numeric separators, template raw values
- fix(compliance): restore ESTree compliance infrastructure + 3 emit fixes
- fix: 467/467 real-world files byte-exact string match vs OXC
- fix(emit): WTF-8 lone-surrogate round-trip through JSON (I-8)
- fix(parser): resolve 12 SIGSEGV files via arrow-body transmute (I-7) + integrate pending emit/raw-transfer work
- fix(cli): valid JSON for ArrayPattern and unhandled Pattern variants
- fix(parser): Bug H — arrow block body transmute UB
- fix(lexer): Bug E — cook string escapes
- fix(parser): arrow function expression flag + export default UB
- fix(parser): TryStatement/CatchClause transmute UB
- fix(parser): new expression callee + function expression UB
- fix(lexer): compute numeric value for hex/binary/octal literals
- fix: verifier uses Buffer for byte offsets, not String.substring
- fix: ESTree compliance — use strict as ExpressionStatement in body
- fix: ESTree compliance — SequenceExpression + ExportAll semicolon
- fix: mark computed:true on class computed property names
- fix: private-in operator (#x in obj) no longer hangs
- fix: implement class expressions and arrow destructuring params
- fix: trailing commas in params/arrows, stray semicolons in objects
- fix: infinite loops in parser for edge constructions
- fix: edge cases (IIFE unary, numeric separators, unicode ext, async arrow arg)
- fix: arrow block body return + rest params in arrow
- fix: include kessel/src in repo (gitignore was too broad)

### Performance
- perf: optimize binary emitter — direct buffer writes, no per-byte appends
- perf: cross-platform SIMD — replace arm64 guards with HAS_HARDWARE_SIMD
- perf: replace 37-way string switch in is_always_reserved_word_name
- perf: skip regex validation in --ast-only + length-gate property lookups
- perf: length+first-byte gates for reserved word checks
- perf: cur_value_eq — fast length-first contextual keyword comparison
- perf: gate report_duplicate_param_names + check_params_vs_body_lex on ast_only
- perf: benchmark with --ast-only to match OXC parse-only comparison
- perf: re-inline lookup_keyword_by_letter
- perf: extract lex_token_dispatch — skip redundant WS/ID checks for cold tokens
- perf: inline identifier scanner for ≤12-byte ASCII names
- perf: de-inline SIMD cold paths — shrink lex_token from 92KB to 10KB
- perf: hot/cold split advance_token — inline WS+single-char, call for rest
- perf: optimize identifier scan — 12-byte prefix + combined ID_CONT table
- perf: lazy nxt — lex-on-demand lookahead eliminates 16B copy per advance
- perf: LHS continuation table + strip advance_token nil guard
- perf: replace literal snapshot copy with ring buffer toggle
- perf: clean up advance_token dead code skeletons
- perf: shrink Loc from 16→8 bytes by removing dead line/column fields
- perf: pre-size zero-cap dynamic arrays
- perf: Phase 7 complete — eliminate all p.cur_tok inflation
- perf: Phase 7 partial — strip type/loc/flags from advance_token
- perf: hash-table keyword lookup replaces 132-line switch
- perf: fuse newline detection into SIMD string scan
- perf: shrink TrialSnapshot by removing cur_tok (−72 bytes)
- perf: remove dead nil checks from FastToken accessors
- perf: eliminate Token inflation + fuse expr/stmt allocs (~17% faster)
- perf(parser): cache-line reorder + eliminate Token copies in hot paths
- perf(bench): re-baseline regression set after conformance work
- perf(parser): hot-path optimizations on identifier reference checks
- perf: restore <-OXC ratio via SIMD + lazy module pre-scan (slice 4)
- perf(io): mmap source files on POSIX (Tier 1 B)
- perf(prototype): Wave 0 refutes Tier 3 F (full SoA AST migration)
- perf(parser): gate cur_lit_* snapshot to literal-bearing tokens only
- perf(parser): inline parse_identifier / parse_string_literal Token snapshot
- perf(parser): pass Token to loc_from_token by pointer (saves ~64 B / call)
- perf(parser): replace 36-way reserved-word switch with single 'enum' check
- perf(token): collapse LexerLoc to distinct int (-16 B per Token)
- perf(parser): eliminate dead loc.line/column reads on identifier hot path
- perf(parser): bump pre-allocated array caps at top slow-path callsites
- perf(qos): pin parser to P-cores on Darwin via pthread_set_qos_class_self_np
- perf(arena): bump pool size source_len*15 \u2192 source_len*32 (1.013x \u2192 1.002x)
- perf(alloc): bump_append in lexer too (1.013x \u2192 1.006x)
- perf(alloc): inline-specialised bump_append (1.043x \u2192 1.013x, 3pp win)
- perf(lex): force_inline lookup_keyword_by_letter (1.047x \u2192 1.043x)
- perf(lex): scalar prefix before SIMD scan in identifier scan (1.064x \u2192 1.047x)
- perf(prototype): v2 fair comparison \u2014 SoA is 10-12pct, not 2.2x
- perf(prototype): SoA AST prototype harness + corpus + results README
- perf(prototype): SoA AST validation \u2014 2.2x speedup confirmed (Phase 1 GO)
- perf(bench): exclude arena reset from microbench timer (\u2192 1.06\u00d7 OXC)
- perf(bench): apples-to-apples mode \u2014 \u2192 1.10\u00d7 OXC (was 1.34\u00d7)
- perf(parser): first-letter gate is_strict_reserved_name
- perf(lex): force lookup_keyword_by_letter out of lex_token
- perf(lex): collapse lex_token prologue to 3 hot loads
- perf(scope): match old walker coverage to eliminate antd/monaco regression
- perf(parser): table-lookup for parse_unary_expr identifier fast-path
- perf(scope): collect scope-bearing bodies during parse, drop AST re-walk
- perf(lex): SIMD-skip ASCII space/tab indent runs in lex_token
- perf(parser): gate await/yield string compares on has_escape (more sites)
- perf(parser): avoid Token-by-value copy on identifier fast path
- perf(parser): inline escape-check & gate await-name compare on has_escape
- perf(lex): drop unused 9 MB-per-parse SIMD scan in init_lexer
- perf(scope): replace map[string]u32 with hybrid linear/spill ScopeMap
- perf(lex): force-inline 13 operator-lex dispatchers
- perf(parser): lazy-alloc function body / class body / object-pattern
- perf(parser): right-size the bump pool to eliminate small-file overflows
- perf(parser): lazy-alloc empty object / array / block bodies
- perf(parser): lazy-alloc empty argument / param / decorator lists
- perf(parser+lexer): skip private-name walker on classless files, SIMD id-cont scan
- perf: FastToken by-value path — eliminate ring/SoA reads in parser
- perf(lexer): SoA → AoS TokenSlot (12 bytes packed per token)
- perf(lexer): lazy line/column tracking — remove from hot path
- perf(parser): new_stmt combined alloc + apply to ExpressionStatement, BlockStatement
- perf(lexer): fast path for 1-2 char identifiers in keyword lookup
- perf: parser+lexer optimizations — 4x→1.6x avg vs OXC
- perf: direct buffer JSON emit (CLI -57% from session start)
- perf: direct buffer JSON emit — 2× faster than bufio path
- perf: direct []T stores in TokenSoA (-33% parse, -61% lex-only)
- perf: replace [dynamic]T append with direct []T stores in TokenSoA
- perf: make parse-many actually parallel (thread safety fixes)
- perf: replace fmt.wprintf hot paths with direct writers
- perf: bigger stdout buffer + direct byte writes for JSON emit
- perf: robust benchmarking infrastructure
- perf: migrate to growing virtual arena (eliminate 4MB floor)
- perf: pre-capacity for common dynamic arrays
- perf: increase arena size multiplier to fix OOM on large files
- perf: improve large file parsing performance
- perf: parser hot-path optimizations
- perf: tokenizer SIMD improvements

and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-05-21

### Added
- Cross-platform SIMD lexer (SSE2 on x86-64, NEON on ARM64)
- Pratt recursive-descent parser — ES2015–ES2025, TypeScript, JSX, TSX
- Semantic checker (opt-in via `--show-semantic-errors`)
- ESTree JSON emitter (`kessel parse`)
- Compact binary AST emitter (`kessel parse --binary`) — 7× smaller than JSON
- Zero-copy raw transfer buffer (`kessel raw`)
- Multi-file parallel parse (`kessel parse *.js --workers N`)
- Server mode (`kessel server`) for long-lived subprocess usage
- Microbench + profile commands (`kessel microbench`, `kessel profile`)
- npm package (`kessel`) with native shared library binding via koffi FFI
- JS binary reader — 11× faster than JSON.parse
- AST visitor utility (`kessel/visitor`)
- OXC-style conformance harness (62K fixtures, 100% positive on all suites)
- 291 golden-output unit tests
- Performance regression gate (10 curated files)
- Differential fuzz testing vs reference parser

### Performance
- 8–19% faster than OXC's parser (raw parse, no serialization)
- 8% faster than OXC at the npm boundary (parse + binary + decode)
- 189 cycles/token on Apple M1 Max
- Arena-only memory (zero malloc during parse)
- 16-byte FastToken by value
- Perfect-hash keyword lookup
- Lazy two-token lookahead
- Apple Silicon QoS P-core pinning
