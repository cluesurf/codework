# TypeScript Generics

Parametric polymorphism constraints variance and type classes.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Declaration site variance

- Feature slug: `declaration-site-variance`
- Support: built in

Specify allowed subtyping directions on a generic declaration.

## Default type arguments

- Feature slug: `default-type-arguments`
- Support: built in

Use a fallback type when an argument is omitted.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

Angle-bracket generic aliases, interfaces, and functions.

```typescript
type CacheEntry<K, V> = {
  key: K
  value: V
  expiresAt: number
}
```

Tradeoff: Cannot reflect on generic type arguments K or V at runtime.

## Recursive bounds

- Feature slug: `recursive-bounds`
- Support: built in

Refer to a type parameter inside its own bound.

## Higher kinded parameters

- Feature slug: `higher-kinded-parameters`
- Support: unsupported

Quantify over type constructors.
