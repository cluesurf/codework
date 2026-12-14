# Common Lisp Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://www.lispworks.com/documentation/HyperSpec/Front/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
