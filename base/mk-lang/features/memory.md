# Mk Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit allocator parameters

- Feature slug: `explicit-allocator-parameters`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Pass memory allocation strategies explicitly into data structures and functions.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Require unique access for the duration of a mutable loan.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Transfer a resource through a value operation.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Lend read access while preventing conflicting writes.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Express relationships between validity periods in signatures.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://zerodayokay.github.io/Mk-Lang/reference/

Reclaim objects unreachable from runtime roots.
