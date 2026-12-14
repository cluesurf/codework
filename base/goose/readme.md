# Goose

Goose is a memory-safe systems language by Wouter van Oortmerssen that eliminates the heap allocator, garbage collector, reference counting, and manual lifetime annotations. Every dynamic value lives inline on statically assigned compiler-managed data stacks that grow by bumping a pointer without moving references and free in one store when a scope exits.

## Implementation notes

- Upstream public repository: [aardappel/goose](https://github.com/aardappel/goose).
- Goose compiles to a single C file for native builds or runs directly in-process via its bundled TinyCC JIT backend. The `01-hello-world` files use upstream hello-world examples from `bench/plb/helloworld/1.goose` and `bench/bddicken/hello-world/goose/run.goose`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Inline data stacks deliver stable references across array growth, compact variable-sized enums, and zero-overhead scope deallocation.
- Removing a general heap limits each data stack to one live growable value and replaces shared-memory threads with isolated worker queues.
