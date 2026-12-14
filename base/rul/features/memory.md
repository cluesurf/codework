# Rul Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Allocate many temporary objects linearly and reclaim them together in constant time.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Lend read access while preventing conflicting writes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported
- Reference: https://github.com/rul-lang/rul#readme

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/rul-lang/rul#readme

Reclaim objects unreachable from runtime roots.
