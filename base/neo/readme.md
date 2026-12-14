# Neo

Neo is a compiled systems programming language by Marco Schwartz designed for LLM agents and native performance. Its self-hosted compiler emits LLVM IR, proves array bounds and division safety statically using Fourier-Motzkin integer constraint elimination, and outlines pure comprehensions and sums for parallel and SIMD execution.

## Implementation notes

- Upstream public repository: [everlight-sh/neo](https://github.com/everlight-sh/neo) and website [neolang.dev](https://neolang.dev).
- Linux builds produce static ELF executables with direct kernel syscalls and no libc or CRT dependency, while ARM64 macOS links only libSystem for parallel dispatch.
- Diagnostics are emitted as structured JSON with counterexamples for unproven refinement obligations.

## Trade-offs

- Compile-time proof checking eliminates bounds checks in hot loops and reports machine-actionable errors for agents.
- Dynamic inputs require explicit `check` guards to establish proof obligations, and the toolchain currently targets Linux and Apple Silicon macOS.
