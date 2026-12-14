# Separan Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://github.com/mocchii2/Separan/blob/main/spec/structural-ai.md

Guarantee spatial and temporal memory safety statically without tracing collection.
