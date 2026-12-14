# CleverLang Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Require unique access for the duration of a mutable loan.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Lend read access while preventing conflicting writes.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported
- Reference: https://github.com/cleverlang/cleverlang#readme

Express relationships between validity periods in signatures.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported
- Reference: https://github.com/cleverlang/cleverlang#readme

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/cleverlang/cleverlang#readme

Reclaim objects unreachable from runtime roots.
