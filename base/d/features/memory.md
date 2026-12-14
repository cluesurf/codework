# D Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Explicit uninitialized memory

- Feature slug: `explicit-uninitialized-memory`
- Support: built in

Opt out of initialization deliberately for performance-critical buffers.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: library

Specify ordering constraints on concurrent atomic operations.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: library

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
