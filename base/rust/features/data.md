# Rust Data

Composite structures algebraic sums memory layouts and properties.

## Niche memory optimization

- Feature slug: `niche-memory-optimization`
- Support: built in

Reuse invalid bit patterns of inner types to store enum discriminants with zero extra bytes.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Tagged enum variants with exhaustive match expressions.

```rust
enum PatchField<T> {
    Keep,
    Clear,
    Set(T),
}

struct UserPatch {
    nickname: PatchField<String>,
}
```

## Alignment controls

- Feature slug: `alignment-controls`
- Support: built in

Specify a required storage alignment.

## Packed records

- Feature slug: `packed-records`
- Support: built in

Reduce automatic padding between fields.

## Record punning

- Feature slug: `record-punning`
- Support: built in

Infer field bindings from matching names.

## Record update

- Feature slug: `record-update`
- Support: built in

Copy a record replacing selected fields.

## Tagged unions

- Feature slug: `tagged-unions`
- Support: built in

Associate alternative specific payloads with tags.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.
