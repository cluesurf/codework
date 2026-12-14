# ll-lang

ll-lang is a self-hosted Hindley-Milner functional language with fifteen keywords, indentation scoping, zero-cost phantom `tag` wrappers, and compile-time physical unit algebra (`Float[m] / Float[s]`). One `.lll` source compiles to F#, TypeScript, Python, Java 21, or C#, backed by one-line regex-parseable error codes and a 30-tool `lllc mcp` server.

## Implementation notes

- Upstream public repository: [Neftedollar/ll-lang](https://github.com/Neftedollar/ll-lang).
- `01-hello-world` follows the exact upstream README `Hello = printfn ...` pattern in `test.lll` with a pure `greeting` definition in `code.lll`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Case-based declarations, unit algebra, and multi-target emission remove boilerplate while catching common call-site mixups statically.
- There are no formal pre/postcondition proofs, the LLVM backend is experimental, and documentation notes a discrepancy between the README MIT mention and the Apache-2.0 LICENSE file.
