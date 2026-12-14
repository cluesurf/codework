# Go Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: built in

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Escape analysis stack promotion

- Feature slug: `escape-analysis-stack-promotion`
- Support: built in

Allocate objects on the stack automatically when the compiler proves they cannot escape.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Value vs reference type distinction

- Feature slug: `value-vs-reference-type-distinction`
- Support: built in

Separate inline stack-copied value types from heap-referenced identity types in declarations.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: library

Specify ordering constraints on concurrent atomic operations.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: library

Expose address based access without ordinary reference checks.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: library

Mark code allowed to perform operations outside static guarantees.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://go.dev/doc/

Low-latency concurrent garbage collector.

```go
func newEntry(key string) *CacheEntry[string, int] {
	return &CacheEntry[string, int]{Key: key, Value: 1}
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
