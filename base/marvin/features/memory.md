# Marvin Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Region types

- Feature slug: `region-types`
- Support: built in

Track groups of allocations with a shared lifetime.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: built in

Specify ordering constraints on concurrent atomic operations.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported

Express relationships between validity periods in signatures.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
