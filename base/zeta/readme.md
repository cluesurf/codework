# Zeta

Compile stack-priority systems code with algebraic concept generics, compile-time evaluation, and Result-based error handling to native binaries through an LLVM backend. Combines Rust-like syntax, Stepanov-inspired algebraic concepts, comptime blocks, and a self-hosting compiler pipeline bootstrapped from Rust into Zeta source files.

## Implementation notes

- Upstream public repository: [murphsicles/zeta](https://github.com/murphsicles/zeta).
- Zeta compiles `.z` files to LLVM IR with AOT and JIT execution modes, featuring `comptime` evaluation, algebraic concepts, and `Result` error propagation.
- The compiler bootstraps from Rust into self-hosted `.z` sources.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Stack-first allocation, compile-time evaluation, and LLVM codegen target predictable low-level binaries.
- Repository status reports show several advertised compiler optimizations (such as full SIMD lowering and bit arrays) are still under construction.
