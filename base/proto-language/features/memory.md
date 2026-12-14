# Proto Language Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://proto.evodesign.org/docs/language/introduction

Guarantee spatial and temporal memory safety statically without tracing collection.
