# Cangjie Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: built in

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
