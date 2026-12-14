# Go Generics

Parametric polymorphism constraints variance and type classes.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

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

## Associated types

- Feature slug: `associated-types`
- Support: unsupported

Let an implementation choose a member type.

## Const generics

- Feature slug: `const-generics`
- Support: unsupported

Pass compile time values as generic arguments.

## Higher kinded parameters

- Feature slug: `higher-kinded-parameters`
- Support: unsupported

Quantify over type constructors.
