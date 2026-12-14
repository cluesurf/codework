# NanoLang

NanoLang is a self-hosting, C-bootstrapped language created by Jordan Hubbard in September 2025. Every function must carry a colocated `shadow` test block or compilation fails, prefix and infix expression notations are supported, a Coq formalization (NanoCore) proves soundness and determinism of the base subset with zero axioms, and backends target C, WebAssembly, LLVM IR, PTX, RISC-V, and a reference-counted VM.

## Implementation notes

- Upstream public repository: [jordanhubbard/nanolang](https://github.com/jordanhubbard/nanolang).
- `01-hello-world` follows the exact upstream README syntax with mandatory `shadow` test blocks in both `code.nano` and `test.nano`.
- This is an emerging 2025 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Mandatory shadow tests, co-process FFI isolation, LSP/DAP tooling, and a Coq-proved base calculus raise baseline reliability for machine-written code.
- Effects, async/await, FFI, and code generation remain outside the formal Coq subset, and native Windows support runs via WSL2.
