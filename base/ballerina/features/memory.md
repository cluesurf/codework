# Ballerina Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Isolated references

- Feature slug: `isolated-references`
- Support: built in

Prevent competing aliases from reading or writing an isolated object.

## Sendable types

- Feature slug: `sendable-types`
- Support: built in

Restrict which values can cross concurrency boundaries.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
