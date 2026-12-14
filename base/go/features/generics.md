# Go Generics

Parametric polymorphism constraints variance and type classes.

## Dictionary passing generics

- Feature slug: `dictionary-passing-generics`
- Support: built in

Compile polymorphic code once by passing runtime method tables for constraints.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://go.dev/doc/

Square-bracket generics with interface constraints.

```go
type CacheEntry[K comparable, V any] struct {
	Key       K
	Value     V
	ExpiresAt uint64
}
```

Tradeoff: Methods on a generic struct cannot introduce additional method-level type parameters.
