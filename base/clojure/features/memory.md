# Clojure Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://clojure.org/guides/getting_started

Guarantee spatial and temporal memory safety statically without tracing collection.

## Transient collections

- Feature slug: `transient-collections`
- Support: built in
- Reference: https://www.clojure.org/reference/transients

Allow scoped mutation while building a persistent result.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
