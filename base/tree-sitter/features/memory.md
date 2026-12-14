# Tree-sitter grammar Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://tree-sitter.github.io/tree-sitter/creating-parsers

Guarantee spatial and temporal memory safety statically without tracing collection.
