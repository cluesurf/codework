# Gojo

Gojo is a prototype systems programming language written in Rust that compiles through C to native binaries with no garbage collector and no `nil`. It enforces move semantics and non-dangling borrows per function without lifetime annotations, represents errors as typed `T ! E` unions, and provides structured concurrency with channels and cancellation.

## Implementation notes

- Upstream public repository: [egoist/gojo](https://github.com/egoist/gojo).
- Nightly release archives target macOS and Linux (x86-64 and arm64) and require a C compiler (`cc`, `clang`, `gcc`, or `zig`) on `PATH`.
- The `01-hello-world` files use the upstream `examples/hello.gojo` program directly and await live toolchain verification in `cluesurf/codework`.

## Trade-offs

- Function-local ownership analysis and C codegen keep compilation fast while reporting proven bounds-check eliminations via `gojo claims`.
- The runtime depends on POSIX with no Windows support, the repository currently carries no explicit license file, and the compiler is documented as a prototype.
