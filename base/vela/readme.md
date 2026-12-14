# Vela

Vela is a Python-syntax ahead-of-time compiler (`.vl` and `.py` files) that reuses the host CPython parser, performs monomorphic type inference, and lowers through a custom linear-scan register allocator and x86-64 machine-code encoder straight to standalone Windows PE32+ executables without LLVM or the CPython runtime.

## Implementation notes

- Upstream public repository: [Vela-Language/Vela](https://github.com/Vela-Language/Vela).
- Targets Windows 10/11 x86-64 with Python 3.10+ on the build host and publishes Windows setup executables and `.tar.gz` archives.
- The `01-hello-world` files use the upstream `examples/hello.vl` program directly and await live Windows toolchain verification in `cluesurf/codework`.

## Trade-offs

- Compiling directly from Python AST to PE32+ binaries yields small standalone executables (~4 KB) and fast compilation without an external linker or LLVM.
- The current native profile covers primitive types and simple functions on Windows x86-64 only, falling back to CPython in `vela run` when source uses lists, dicts, classes, imports, or exceptions.
