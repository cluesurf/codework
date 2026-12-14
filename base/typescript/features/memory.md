# TypeScript Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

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
