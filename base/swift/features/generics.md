# Swift Generics

Parametric polymorphism constraints variance and type classes.

## Existential opening

- Feature slug: `existential-opening`
- Support: built in

Temporarily expose the hidden concrete type of a packaged value.

## Associated types

- Feature slug: `associated-types`
- Support: built in

Let an implementation choose a member type.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Conditional conformance

- Feature slug: `conditional-conformance`
- Support: built in

Provide an implementation only for qualifying parameters.

## Dictionary passing generics

- Feature slug: `dictionary-passing-generics`
- Support: built in

Compile polymorphic code once by passing runtime method tables for constraints.

## Existential packaging

- Feature slug: `existential-packaging`
- Support: built in

Hide a chosen implementation type behind available operations.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Angle-bracket generics with protocol constraints.

```swift
struct CacheEntry<Key: Hashable, Value> {
    let key: Key
    let value: Value
    let expiresAt: UInt64
}
```

Tradeoff: Protocol witness tables introduce subtle ABI constraints across binary modules.

## Monomorphization

- Feature slug: `monomorphization`
- Support: built in

Compile generic code into specialized machine code for each concrete type argument.

## Opaque return types

- Feature slug: `opaque-return-types`
- Support: built in

Hide one concrete return type behind a constraint.

## Pack expansion

- Feature slug: `pack-expansion`
- Support: built in

Generate one expression or type per pack element.

## Parameter packs

- Feature slug: `parameter-packs`
- Support: built in

Abstract over a variable length sequence of arguments.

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

## Type classes

- Feature slug: `type-classes`
- Support: built in

Resolve overloaded operations through instances.
