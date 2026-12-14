# Prism (2026) Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Guarantee spatial and temporal memory safety statically without tracing collection.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Insert retains and releases for object lifetimes.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Run destruction logic when an owned value leaves its lifetime.
