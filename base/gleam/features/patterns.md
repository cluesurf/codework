# Gleam Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://tour.gleam.run

Exhaustive case expressions over custom types, lists, and bit arrays.

```rust
pub type PatchField(t) {
  Keep
  Clear
  Set(value: t)
}
```
