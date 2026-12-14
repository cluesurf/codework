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

## Data classes and derived records

- Feature slug: `data-classes-and-derived-records`
- Support: built in

Automatically synthesize equality hashing copying and formatting for value records.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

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

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Tagged unions

- Feature slug: `tagged-unions`
- Support: built in

Associate alternative specific payloads with tags.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Untagged unions

- Feature slug: `untagged-unions`
- Support: built in

Overlay several representations in the same storage.

## Weak references

- Feature slug: `weak-references`
- Support: library

Refer to an object without keeping it alive.
