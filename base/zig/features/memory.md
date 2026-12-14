# Zig Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in

Pass memory allocation strategies explicitly into data structures and functions.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Explicit uninitialized memory

- Feature slug: `explicit-uninitialized-memory`
- Support: built in

Opt out of initialization deliberately for performance-critical buffers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://ziglang.org/documentation/master/

Explicit allocators and debug-mode safety checks without borrow checking.

```rust
const buffer = try allocator.alloc(u8, 256);
defer allocator.free(buffer);
```

Tradeoff: Manual memory management avoids borrow-checker complexity while relying on safe-mode runtime checks and testing for lifetime bugs.
