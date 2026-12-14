# LLMLang

LLMLang is a Rust-implemented, LLVM-backed systems language written for extreme token density. Source uses single-character prefix-arity ASCII operators, De Bruijn indices (`^0`, `^1`), compile-time affine ownership (`>` move, `$` borrow, `~` mutable borrow), compiler-injected OpenTelemetry spans, and an OpenCL JIT fallback for pure `map` kernels over struct-of-arrays columns.

## Implementation notes

- Upstream public repository: [paulprogrammer/llmlang](https://github.com/paulprogrammer/llmlang).
- `01-hello-world` uses the documented `.` sequencing and `) 1 "..."` stdout write operator from the upstream README in `test.llm` alongside a pure greeting helper stub in `code.llm`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Fixed-arity prefix forms remove parentheses and precedence ambiguity while keeping compile-time affine move checking and an AST-aware MCP server (`llm-mcp`).
- Human readability is explicitly a non-goal, and the early v0.4 compiler and C runtime have minimal external testing.
