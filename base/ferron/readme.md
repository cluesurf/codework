# Ferron

Ferron is a self-hosted statically typed language by Vadim Suharnikov compiling to native code via LLVM and to WebAssembly for its browser playground. It pairs capability-passing I/O, affine resources, cycle-detecting memory management, refinement types, generators, and typed actors without a borrow checker or exceptions.

## Implementation notes

- Official site: [ferron-lang.dev](https://ferron-lang.dev), tour [ferron-lang.dev/tour](https://ferron-lang.dev/tour), and GitHub org [github.com/ferron-lang](https://github.com/ferron-lang).
- Version 0.11.0-alpha.1 rewrote both the compiler and runtime (values, cycle collector, actor scheduler, Linux epoll reactor, Wasm runtime) in pure Ferron.

## Trade-offs

- Offers ergonomic safety, visible effects, and actor concurrency with zero borrow-checker lifetime annotations.
- Source code is still preparing to open publicly during alpha development.
