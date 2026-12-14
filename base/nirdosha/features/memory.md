# Nirdosha Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://github.com/kannamma-labs/nirdosha/wiki

Guarantee spatial and temporal memory safety statically without tracing collection.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: unsupported
- Reference: https://github.com/kannamma-labs/nirdosha/wiki

Require unique access for the duration of a mutable loan.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/kannamma-labs/nirdosha/wiki

Reclaim objects unreachable from runtime roots.
