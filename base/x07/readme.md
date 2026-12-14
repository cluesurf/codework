# X07

X07 is a Rust-implemented language that eliminates text syntax in favor of versioned `x07AST` JSON documents (`*.x07.json`) compiled to C native binaries and WebAssembly. Edits and compiler quickfixes are applied as RFC 6902 JSON Patch operations, and programs run inside deterministic solve worlds or policy-gated OS capability worlds.

## Implementation notes

- Upstream public repository: [x07lang/x07](https://github.com/x07lang/x07).
- `01-hello-world` provides starter `x07.x07ast@0.4.0` JSON modules in `code.x07.json` and `test.x07.json`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Canonical JSON ASTs, mechanical JSON Patch quickfixes, and versioned `/agent` JSON portals remove text-formatting drift from automated edit loops.
- Raw JSON AST files are verbose for human review and still carry early-stage ecosystem adoption.
