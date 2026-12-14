# Goose Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/aardappel/goose#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in
- Reference: https://github.com/aardappel/goose#readme

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in
- Reference: https://github.com/aardappel/goose#readme

Allocate many temporary objects linearly and reclaim them together in constant time.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported
- Reference: https://github.com/aardappel/goose#readme

Insert retains and releases for object lifetimes.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported
- Reference: https://github.com/aardappel/goose#readme

Express relationships between validity periods in signatures.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported
- Reference: https://github.com/aardappel/goose#readme

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/aardappel/goose#readme

Reclaim objects unreachable from runtime roots.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: unsupported
- Reference: https://github.com/aardappel/goose#readme

Mark code allowed to perform operations outside static guarantees.
