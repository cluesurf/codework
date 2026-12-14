# Rust Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Drop checking

- Feature slug: `drop-checking`
- Support: built in

Constrain lifetimes of data accessible from destructors.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in

Pass memory allocation strategies explicitly into data structures and functions.

## Interior mutability

- Feature slug: `interior-mutability`
- Support: built in

Permit controlled writes through shared references.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Compile-time ownership and borrow checking.

```rust
fn summarize(buffer: &str) -> usize {
    buffer.len()
}

let owned = String::from("code.surf");
let length = summarize(&owned);
```

Tradeoff: Cyclic graphs and self-referential structures require indices, Rc/Arc, or arena patterns.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Partial moves

- Feature slug: `partial-moves`
- Support: built in

Move a field while preserving access to unaffected fields.

## Pinning

- Feature slug: `pinning`
- Support: built in

Restrict moving a value through a pointer interface.

## Sendable types

- Feature slug: `sendable-types`
- Support: built in

Restrict which values can cross concurrency boundaries.

## Strict pointer provenance

- Feature slug: `strict-pointer-provenance`
- Support: built in

Track allocation identity alongside raw addresses to eliminate pointer-integer aliasing bugs.

## Two phase borrowing

- Feature slug: `two-phase-borrowing`
- Support: built in
- Reference: https://rustc-dev-guide.rust-lang.org/borrow_check/two_phase_borrows.html

Reserve some mutable borrows before activating exclusive access.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: built in

Specify ordering constraints on concurrent atomic operations.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in

Require unique access for the duration of a mutable loan.

## Explicit uninitialized memory

- Feature slug: `explicit-uninitialized-memory`
- Support: built in

Opt out of initialization deliberately for performance-critical buffers.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: built in

Express relationships between validity periods in signatures.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Nonlexical lifetimes

- Feature slug: `nonlexical-lifetimes`
- Support: built in

End loans according to control flow and actual uses.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Split field borrowing

- Feature slug: `split-field-borrowing`
- Support: built in

Borrow disjoint fields of one struct mutably at the same time.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in

Designate accesses requiring implementation defined observable treatment.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: library

Allocate many temporary objects linearly and reclaim them together in constant time.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: library

Insert retains and releases for object lifetimes.

## Copy on write

- Feature slug: `copy-on-write`
- Support: library

Share backing storage until a mutation requires separation.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
