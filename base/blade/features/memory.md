# Blade Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Cycle detecting reference counting

- Feature slug: `cycle-detecting-reference-counting`
- Support: built in

Combine deterministic reference counting with automatic cycle reclamation.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
