# Echo Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Insert retains and releases for object lifetimes.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Transfer a resource through a value operation.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Expose address based access without ordinary reference checks.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Mark code allowed to perform operations outside static guarantees.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in
- Reference: https://github.com/echolang/echo#readme

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/echolang/echo#readme

Reclaim objects unreachable from runtime roots.
