# ATS Types

Static and dynamic typing inference narrowing and type computation.

## Levity and representation polymorphism

- Feature slug: `levity-and-representation-polymorphism`
- Support: built in

Abstract polymorphic code over boxed unboxed and different-sized memory representations.

## Typestate checking

- Feature slug: `typestate-checking`
- Support: built in

Encode valid protocol state transitions directly in static object or value types.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Non-empty and bounded numeric types

- Feature slug: `non-empty-and-bounded-numeric-types`
- Support: built in

Constrain integer ranges or non-empty intervals directly within declared types.

## Null safety

- Feature slug: `null-safety`
- Support: built in

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Opaque aliases

- Feature slug: `opaque-aliases`
- Support: built in
- Reference: https://docs.scala-lang.org/scala3/book/types-opaque-types.html

Expose abstract identity outside a defining scope.

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in

Check expression types before execution.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type erasure

- Feature slug: `type-erasure`
- Support: built in

Remove selected static type information during translation.

## Type inference

- Feature slug: `type-inference`
- Support: built in

Deduce expression and declaration types without explicit annotations.

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.
