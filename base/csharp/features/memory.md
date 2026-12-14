# C# Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://learn.microsoft.com/en-us/dotnet/csharp/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Stack only types

- Feature slug: `stack-only-types`
- Support: built in

Restrict values from escaping into ordinary managed heap storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.
