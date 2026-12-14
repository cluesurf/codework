# Gleam Data

Composite structures algebraic sums memory layouts and properties.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://tour.gleam.run

Custom types with exhaustive case matching.

```rust
pub type PatchField(t) {
  Keep
  Clear
  Set(value: t)
}
```

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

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
