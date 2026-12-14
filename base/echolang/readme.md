# Echo

Echo is a statically typed, natively compiled language written in C++ that pairs PHP-flavored syntax with an LLVM backend and single-binary output. Value structs, reference-counted classes, monomorphized generics, explicit `result` error handling, and `law` declarations proved by the Lean-verified `echo-checker` kernel ship together in the `echoc` toolchain.

## Implementation notes

- Upstream public repository: [echolang/echo](https://github.com/echolang/echo).
- `01-hello-world` puts the upstream `abs` function and `law` declaration in `code.eco` and the upstream single-line Hello Echo program in `test.eco`, built via `echoc build`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Compiling directly via LLVM with compiled-in reference counting removes garbage collection pauses and ships one native executable without a separate runtime.
- Despite PHP-like syntax, Echo does not execute existing PHP files because its static types, value structs, and `mv` ownership semantics define a separate language.
