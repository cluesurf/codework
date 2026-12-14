# Erlang Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://www.erlang.org/doc/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Tagged pointers and NaN boxing

- Feature slug: `tagged-pointers-and-nan-boxing`
- Support: built in

Pack dynamic type tags into spare pointer or floating-point bit patterns.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
