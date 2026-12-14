# Swift Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Deterministic ARC with noncopyable ownership types.

```swift
struct FileHandle: ~Copyable {
    let descriptor: Int32
    consuming func close() {}
}
```

## Mutable value semantics

- Feature slug: `mutable-value-semantics`
- Support: built in
- Reference: https://www.hylo-lang.org/

Provide in-place mutation with local value reasoning and zero hidden aliasing.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Sendable types

- Feature slug: `sendable-types`
- Support: built in

Restrict which values can cross concurrency boundaries.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in

Insert retains and releases for object lifetimes.

## Copy on write

- Feature slug: `copy-on-write`
- Support: built in

Share backing storage until a mutation requires separation.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Escape analysis stack promotion

- Feature slug: `escape-analysis-stack-promotion`
- Support: built in

Allocate objects on the stack automatically when the compiler proves they cannot escape.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Unowned references

- Feature slug: `unowned-references`
- Support: built in

Refer without retention under an assumed lifetime relationship.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: library

Expose address based access without ordinary reference checks.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: library

Mark code allowed to perform operations outside static guarantees.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
