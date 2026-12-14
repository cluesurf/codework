# C++ Generics

Parametric polymorphism constraints variance and type classes.

## Substitution failure

- Feature slug: `substitution-failure`
- Support: built in
- Reference: https://en.cppreference.com/cpp/language/sfinae

Discard an overload when substitution in the immediate context fails.

## Associated types

- Feature slug: `associated-types`
- Support: built in

Let an implementation choose a member type.

## Bounded parameters

- Feature slug: `bounded-parameters`
- Support: built in

Require a type argument to meet stated constraints.

## Concepts

- Feature slug: `concepts`
- Support: built in

Express compile time requirements on template arguments.

## Const generics

- Feature slug: `const-generics`
- Support: built in

Pass compile time values as generic arguments.

## Default type arguments

- Feature slug: `default-type-arguments`
- Support: built in

Use a fallback type when an argument is omitted.

## Fold expressions

- Feature slug: `fold-expressions`
- Support: built in
- Reference: https://en.cppreference.com/cpp/language/fold

Reduce a parameter pack with an operator.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in

Abstract definitions over types.

## Monomorphization

- Feature slug: `monomorphization`
- Support: built in

Compile generic code into specialized machine code for each concrete type argument.

## Pack expansion

- Feature slug: `pack-expansion`
- Support: built in

Generate one expression or type per pack element.

## Parameter packs

- Feature slug: `parameter-packs`
- Support: built in

Abstract over a variable length sequence of arguments.

## Partial specialization

- Feature slug: `partial-specialization`
- Support: built in

Replace a generic implementation for a pattern of arguments.

## Recursive bounds

- Feature slug: `recursive-bounds`
- Support: built in

Refer to a type parameter inside its own bound.
