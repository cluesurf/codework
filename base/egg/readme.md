# Egg

Build fast, memory-safe systems software, network servers, and microVM monitors where every I/O and allocation authority is passed explicitly as a typed capability. Combines zero-ambient-authority capability parameters (uses io, alloc), single-owner buffers without lifetime annotations, checked arithmetic and indexing, and Erlang-style message passing over C99 codegen.

## Implementation notes

- Upstream public repository: [femto/egg](https://github.com/femto/egg).
- Egg compiles `.egg` files via `eggc` to portable C99 with single-owner memory safety, `defer`/`errdefer`, checked integer overflow, and explicit `uses io, alloc` capability signatures.
- Threads exchange owned buffers over channels or immutable `Shared(T)` values without locks.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Capability-passing signatures and single-owner checks prevent leaks, data races, and hidden ambient I/O without lifetime annotations.
- Inner-loop bounds-check elimination and non-blocking async I/O event loops are still pending.
