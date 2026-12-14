# Pony Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Capability recovery

- Feature slug: `capability-recovery`
- Support: built in

Regain stronger reference permissions in a restricted scope.

## Isolated references

- Feature slug: `isolated-references`
- Support: built in

Prevent competing aliases from reading or writing an isolated object.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://tutorial.ponylang.io/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Reference capabilities

- Feature slug: `reference-capabilities`
- Support: built in
- Reference: https://tutorial.ponylang.io/reference-capabilities/

Encode what aliases of a reference may read or write.

## Sendable types

- Feature slug: `sendable-types`
- Support: built in

Restrict which values can cross concurrency boundaries.

## Viewpoint adaptation

- Feature slug: `viewpoint-adaptation`
- Support: built in
- Reference: https://tutorial.ponylang.io/reference-capabilities/combining-capabilities.html

Derive field access permissions from receiver and field capabilities.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.
