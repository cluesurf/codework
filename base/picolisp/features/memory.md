# PicoLisp Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tagged pointers and NaN boxing

- Feature slug: `tagged-pointers-and-nan-boxing`
- Support: built in

Pack dynamic type tags into spare pointer or floating-point bit patterns.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.
