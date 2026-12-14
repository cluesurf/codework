# MATLAB Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in

Insert retains and releases for object lifetimes.

## Copy on write

- Feature slug: `copy-on-write`
- Support: built in

Share backing storage until a mutation requires separation.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
