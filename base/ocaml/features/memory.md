# OCaml Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://ocaml.org/docs

Guarantee spatial and temporal memory safety statically without tracing collection.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: built in

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Escape analysis stack promotion

- Feature slug: `escape-analysis-stack-promotion`
- Support: built in

Allocate objects on the stack automatically when the compiler proves they cannot escape.

## Tagged pointers and NaN boxing

- Feature slug: `tagged-pointers-and-nan-boxing`
- Support: built in

Pack dynamic type tags into spare pointer or floating-point bit patterns.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
