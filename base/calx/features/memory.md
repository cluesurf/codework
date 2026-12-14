# Calx Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://calxlang.com

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://calxlang.com

Run destruction logic when an owned value leaves its lifetime.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in
- Reference: https://calxlang.com

Mark code allowed to perform operations outside static guarantees.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported
- Reference: https://calxlang.com

Insert retains and releases for object lifetimes.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://calxlang.com

Reclaim objects unreachable from runtime roots.
