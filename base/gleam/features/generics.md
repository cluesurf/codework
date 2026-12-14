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

## Phantom parameters

- Feature slug: `phantom-parameters`
- Support: built in

Distinguish types using parameters absent from stored data.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: unsupported

Require a type argument to meet stated constraints.

## Higher kinded parameters

- Feature slug: `higher-kinded-parameters`
- Support: unsupported

Quantify over type constructors.

## Type classes

- Feature slug: `type-classes`
- Support: unsupported

Resolve overloaded operations through instances.
