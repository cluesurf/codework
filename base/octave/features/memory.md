# GNU Octave Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in

Insert retains and releases for object lifetimes.

## Copy on write

- Feature slug: `copy-on-write`
- Support: built in

Share backing storage until a mutation requires separation.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.
