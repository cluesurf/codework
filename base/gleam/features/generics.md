# Gleam Generics

Parametric polymorphism constraints variance and type classes.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://tour.gleam.run

Parenthesized lowercase type parameters.

```rust
pub type CacheEntry(k, v) {
  CacheEntry(key: k, value: v, expires_at: Int)
}
```
