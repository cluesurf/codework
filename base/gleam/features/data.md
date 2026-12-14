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
