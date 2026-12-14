# Vanta Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/vantamaxx/vanta#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in
- Reference: https://github.com/vantamaxx/vanta#readme

Allocate many temporary objects linearly and reclaim them together in constant time.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://github.com/vantamaxx/vanta#readme

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in
- Reference: https://github.com/vantamaxx/vanta#readme

Require unique access for the duration of a mutable loan.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/vantamaxx/vanta#readme

Lend read access while preventing conflicting writes.
