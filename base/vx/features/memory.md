# Vx Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://vxlang.org/docs/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Strict pointer provenance

- Feature slug: `strict-pointer-provenance`
- Support: built in
- Reference: https://vxlang.org/docs/

Track allocation identity alongside raw addresses to eliminate pointer-integer aliasing bugs.
