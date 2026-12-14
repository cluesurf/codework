# Eshkol

Compile homoiconic Scheme programs to native LLVM machine code, bytecode, or WebAssembly with compiler-primitive symbolic, forward-mode, and reverse-mode automatic differentiation. Embeds exact vector calculus, region-based explicit reclamation, ownership checks, capability sandboxing, and exact rational tensors directly into an LLVM-compiled R7RS-inspired Scheme with a matching browser bytecode VM.

## Implementation notes

- Upstream public repository: [tsotchke/eshkol](https://github.com/tsotchke/eshkol).
- Eshkol compiles Scheme-shaped `.esk` source files via LLVM to native binaries and WebAssembly, with a matching 73-opcode bytecode VM for browser execution.
- Symbolic, forward-mode, and reverse-mode automatic differentiation are compiler primitives rather than external libraries.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Region teardown, typestate resource handles, and native AD avoid GC pauses while delivering exact derivatives.
- Combining an LLVM backend, bytecode VM, HoTT foundations, and AD primitives yields a broad compiler surface still maturing across releases.
