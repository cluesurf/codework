# Ironwood

Ironwood is an ahead-of-time compiled object-oriented systems language that preserves familiar Java syntax, classes, generics, and exceptions while targeting standalone native executables through LLVM without a JVM or JIT. Ordinary references live on an exact nonmoving managed heap reclaimed only when the program calls `Memory.collect()`, paired with built-in object pooling and block-scoped `defer`.

## Implementation notes

- Upstream public repository: [ironwood-lang/ironwood](https://github.com/ironwood-lang/ironwood).
- Ironwood places each top-level class in a matching `.iron` file beneath a package source directory and uses a two-step `ironwoodc` compile plus `ironwoodc --link --main-class ... -O3` build flow. `01-hello-world` stages the upstream `Chatter.iron` helper in `code.iron` and `Hello.iron` entry class in `test.iron`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Closed-world LLVM compilation with explicit synchronous collection keeps GC pauses off latency-critical paths while preserving Java-familiar code structure.
- Allocation-heavy loops that do not call `Memory.collect()` or reuse pooled objects will fail with `OutOfMemoryError`, and object references remain nullable.
