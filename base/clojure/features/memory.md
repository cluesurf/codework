# Clojure Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Transient collections

- Feature slug: `transient-collections`
- Support: built in
- Reference: https://www.clojure.org/reference/transients

Allow scoped mutation while building a persistent result.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.
