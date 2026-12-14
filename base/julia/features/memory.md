# Julia Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://docs.julialang.org/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Escape analysis stack promotion

- Feature slug: `escape-analysis-stack-promotion`
- Support: built in

Allocate objects on the stack automatically when the compiler proves they cannot escape.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
