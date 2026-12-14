# Java Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: built in

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Escape analysis stack promotion

- Feature slug: `escape-analysis-stack-promotion`
- Support: built in

Allocate objects on the stack automatically when the compiler proves they cannot escape.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: library

Specify ordering constraints on concurrent atomic operations.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: unsupported

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.
