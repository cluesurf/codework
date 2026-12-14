# Gojo Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Require unique access for the duration of a mutable loan.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Transfer a resource through a value operation.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/egoist/gojo#readme

Lend read access while preventing conflicting writes.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported
- Reference: https://github.com/egoist/gojo#readme

Express relationships between validity periods in signatures.
