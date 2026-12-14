# Declare Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/davidtemkin/declarelang#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in
- Reference: https://github.com/davidtemkin/declarelang#readme

Reclaim objects unreachable from runtime roots.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported
- Reference: https://github.com/davidtemkin/declarelang#readme

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: unsupported
- Reference: https://github.com/davidtemkin/declarelang#readme

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported
- Reference: https://github.com/davidtemkin/declarelang#readme

Expose address based access without ordinary reference checks.
