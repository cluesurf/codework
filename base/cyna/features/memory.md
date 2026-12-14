# Cyna Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Run destruction logic when an owned value leaves its lifetime.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Transfer a resource through a value operation.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Expose address based access without ordinary reference checks.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Lend read access while preventing conflicting writes.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in
- Reference: https://github.com/neucine/cyna#readme

Mark code allowed to perform operations outside static guarantees.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/neucine/cyna#readme

Reclaim objects unreachable from runtime roots.
