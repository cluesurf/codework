# Haskell Generics

Parametric polymorphism constraints variance and type classes.

## Existential opening

- Feature slug: `existential-opening`
- Support: built in

Temporarily expose the hidden concrete type of a packaged value.

## Functional dependencies

- Feature slug: `functional-dependencies`
- Support: built in

Declare which class parameters determine other parameters.

## Instance search priorities

- Feature slug: `instance-search-priorities`
- Support: built in

Use priority rules to choose among inferred instances.

## Polymorphic recursion

- Feature slug: `polymorphic-recursion`
- Support: built in

Call a recursive definition at a different instantiation of its type.

## Type families

- Feature slug: `type-families`
- Support: built in

Define equations that compute types from types.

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

Abstract definitions over types.

## Higher kinded parameters

- Feature slug: `higher-kinded-parameters`
- Support: built in

Quantify over type constructors.

## Higher rank types

- Feature slug: `higher-rank-types`
- Support: built in

Place universal quantifiers inside argument types.

## Orphan rules

- Feature slug: `orphan-rules`
- Support: built in

Restrict where implementations for external types can be defined.

## Phantom parameters

- Feature slug: `phantom-parameters`
- Support: built in

Distinguish types using parameters absent from stored data.

## Type classes

- Feature slug: `type-classes`
- Support: built in

Resolve overloaded operations through instances.

## Sealed traits and type classes

- Feature slug: `sealed-traits-and-type-classes`
- Support: workaround

Restrict trait implementations to the defining module while keeping usage public.
