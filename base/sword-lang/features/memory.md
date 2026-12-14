# Sword Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in
- Reference: https://github.com/swordlang/sword#readme

Pass memory allocation strategies explicitly into data structures and functions.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in
- Reference: https://github.com/swordlang/sword#readme

Allocate many temporary objects linearly and reclaim them together in constant time.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in
- Reference: https://github.com/swordlang/sword#readme

Expose address based access without ordinary reference checks.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://github.com/swordlang/sword#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/swordlang/sword#readme

Reclaim objects unreachable from runtime roots.
