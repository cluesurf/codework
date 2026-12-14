# TypeScript Generics

Parametric polymorphism constraints variance and type classes.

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
