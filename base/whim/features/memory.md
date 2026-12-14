# Whim Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://whim.sh/usage/getting-started.html

Guarantee spatial and temporal memory safety statically without tracing collection.

## Mutable value semantics

- Feature slug: `mutable-value-semantics`
- Support: built in
- Reference: https://www.hylo-lang.org/

Provide in-place mutation with local value reasoning and zero hidden aliasing.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported
- Reference: https://whim.sh/usage/getting-started.html

Expose address based access without ordinary reference checks.
