# Gleam Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://tour.gleam.run

Runs on BEAM per-process GC or JS engine GC.

```rust
let entry = CacheEntry(key: "theme", value: "gray", expires_at: 3600)
```
