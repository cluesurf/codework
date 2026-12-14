# Java Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://docs.oracle.com/en/java/

Guarantee spatial and temporal memory safety statically without tracing collection.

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

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.
