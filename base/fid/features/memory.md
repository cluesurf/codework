# Fid Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://fid-lang.org/docs

Guarantee spatial and temporal memory safety statically without tracing collection.

## Copy on write

- Feature slug: `copy-on-write`
- Support: built in
- Reference: https://fid-lang.org/docs

Share backing storage until a mutation requires separation.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://fid-lang.org/docs

Run destruction logic when an owned value leaves its lifetime.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: built in
- Reference: https://fid-lang.org/docs

Express relationships between validity periods in signatures.
