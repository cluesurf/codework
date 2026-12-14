# C++ Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in

Pass memory allocation strategies explicitly into data structures and functions.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: built in

Specify ordering constraints on concurrent atomic operations.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in

Designate accesses requiring implementation defined observable treatment.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://en.cppreference.com/w/

Guarantee spatial and temporal memory safety statically without tracing collection.
