# AMOS BASIC Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: workaround

Expose address based access without ordinary reference checks.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.
