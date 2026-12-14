# Rust Generics

Parametric polymorphism constraints variance and type classes.

## Generic associated types

- Feature slug: `generic-associated-types`
- Support: built in

Parameterize a member type over further inputs.

## Negative trait bounds

- Feature slug: `negative-trait-bounds`
- Support: built in

Constrain a generic parameter to types that explicitly do not implement a trait.

## Associated types

- Feature slug: `associated-types`
- Support: built in

Let an implementation choose a member type.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Coherence checks

- Feature slug: `coherence-checks`
- Support: built in

Reject conflicting implementations for the same inputs.

## Conditional conformance

- Feature slug: `conditional-conformance`
- Support: built in

Provide an implementation only for qualifying parameters.

## Const generics

- Feature slug: `const-generics`
- Support: built in

Pass compile time values as generic arguments.

## Default type arguments

- Feature slug: `default-type-arguments`
- Support: built in

Use a fallback type when an argument is omitted.

## Existential packaging

- Feature slug: `existential-packaging`
- Support: built in

Hide a chosen implementation type behind available operations.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Angle-bracket generics with trait bounds and monomorphization.

```rust
struct CacheEntry<K, V> {
    key: K,
    value: V,
    expires_at: u64,
}
```

Tradeoff: Monomorphization increases binary size and compile time when instantiated over many concrete types.

## Higher rank types

- Feature slug: `higher-rank-types`
- Support: built in

Place universal quantifiers inside argument types.

## Monomorphization

- Feature slug: `monomorphization`
- Support: built in

Compile generic code into specialized machine code for each concrete type argument.

## Opaque return types

- Feature slug: `opaque-return-types`
- Support: built in

Hide one concrete return type behind a constraint.

## Orphan rules

- Feature slug: `orphan-rules`
- Support: built in

Restrict where implementations for external types can be defined.

## Recursive bounds

- Feature slug: `recursive-bounds`
- Support: built in

Refer to a type parameter inside its own bound.

## Type classes

- Feature slug: `type-classes`
- Support: built in

Resolve overloaded operations through instances.

## Phantom parameters

- Feature slug: `phantom-parameters`
- Support: library

Distinguish types using parameters absent from stored data.

## Sealed traits and type classes

- Feature slug: `sealed-traits-and-type-classes`
- Support: workaround

Restrict trait implementations to the defining module while keeping usage public.

## Higher kinded parameters

- Feature slug: `higher-kinded-parameters`
- Support: unsupported

Quantify over type constructors.
