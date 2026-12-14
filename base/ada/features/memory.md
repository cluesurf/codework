# Ada Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in

Pass memory allocation strategies explicitly into data structures and functions.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in

Designate accesses requiring implementation defined observable treatment.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
