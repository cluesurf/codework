# Kotlin Generics

Parametric polymorphism constraints variance and type classes.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Declaration site variance

- Feature slug: `declaration-site-variance`
- Support: built in

Specify allowed subtyping directions on a generic declaration.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Angle-bracket generics with out/in variance and inline reified types.

```kotlin
data class CacheEntry<K, V>(
    val key: K,
    val value: V,
    val expiresAt: ULong,
)
```

Tradeoff: JVM type erasure hides generic type arguments at runtime unless marked reified on inline functions.

## Recursive bounds

- Feature slug: `recursive-bounds`
- Support: built in

Refer to a type parameter inside its own bound.

## Reified parameters

- Feature slug: `reified-parameters`
- Support: built in

Make generic argument information available to executing code.

## Sealed traits and type classes

- Feature slug: `sealed-traits-and-type-classes`
- Support: built in

Restrict trait implementations to the defining module while keeping usage public.

## Use site variance

- Feature slug: `use-site-variance`
- Support: built in

Restrict reads or writes at a particular generic use.
