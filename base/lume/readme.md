# Lume

Lume (mavboas/lume) is an experimental Go-implemented backend language that is immutable by default and transpiles `.lm` source to Go binaries via `go build`. Its standout agent tool is `lume kb pack`, which builds a local Markdown knowledge base from language docs, examples, and 37 structured semantic diagnostics and extracts query-scoped context packs under a caller-chosen token cap.

## Implementation notes

- Upstream public repository: [mavboas/lume](https://github.com/mavboas/lume).
- `01-hello-world` places a pure `greeting() -> str` function in `code.lm` and a `main()` entry point calling `print` in `test.lm`. Because multi-file module imports are on Lume's roadmap rather than shipped in v0.1, `test.lm` includes the pure greeting call directly.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Immutable value derivation via `.with()` and budgeted `lume kb pack` context retrieval keep generated backend code predictable and compact.
- Many planned features including modules, ADTs, lambdas, `Result`/`Option`, and refinement types are not yet implemented in the v0.1 compiler.
