# hd-lang Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Explicitly release allocated storage.
