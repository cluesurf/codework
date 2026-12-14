# c6 Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Insert retains and releases for object lifetimes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Expose address based access without ordinary reference checks.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://github.com/c6lang/c6#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/c6lang/c6#readme

Reclaim objects unreachable from runtime roots.
