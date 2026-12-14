# Narra Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Generational references

- Feature slug: `generational-references`
- Support: built in
- Reference: https://github.com/lxsmnsyc/narra#readme

Check a generation identifier to detect stale references.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/lxsmnsyc/narra#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Mutable value semantics

- Feature slug: `mutable-value-semantics`
- Support: built in
- Reference: https://www.hylo-lang.org/

Provide in-place mutation with local value reasoning and zero hidden aliasing.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in
- Reference: https://github.com/lxsmnsyc/narra#readme

Insert retains and releases for object lifetimes.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://github.com/lxsmnsyc/narra#readme

Run destruction logic when an owned value leaves its lifetime.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/lxsmnsyc/narra#readme

Reclaim objects unreachable from runtime roots.
