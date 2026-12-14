# C Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Strict pointer provenance

- Feature slug: `strict-pointer-provenance`
- Support: built in

Track allocation identity alongside raw addresses to eliminate pointer-integer aliasing bugs.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: built in

Specify ordering constraints on concurrent atomic operations.

## Explicit uninitialized memory

- Feature slug: `explicit-uninitialized-memory`
- Support: built in

Opt out of initialization deliberately for performance-critical buffers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Restrict qualifiers

- Feature slug: `restrict-qualifiers`
- Support: built in

Promise access discipline for potentially aliased storage.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in

Designate accesses requiring implementation defined observable treatment.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: library

Allocate many temporary objects linearly and reclaim them together in constant time.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
