# TypeScript Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Tagged pointers and NaN boxing

- Feature slug: `tagged-pointers-and-nan-boxing`
- Support: built in

Pack dynamic type tags into spare pointer or floating-point bit patterns.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: library

Specify ordering constraints on concurrent atomic operations.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://www.typescriptlang.org/docs/

Runs on JavaScript engine garbage collection.

```typescript
function createBuffer(entries: string[]): Map<string, number> {
  return new Map(entries.map((entry, index) => [entry, index]))
}
```

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: unsupported

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.
