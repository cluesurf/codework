# Gleam Binding

Variable scoping assignment destructuring and lexical visibility.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in
- Reference: https://tour.gleam.run

All values and bindings are strictly immutable.

```rust
let base = CacheEntry(key: "k", value: 1, expires_at: 60)
let updated = CacheEntry(..base, value: 2)
```

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.
