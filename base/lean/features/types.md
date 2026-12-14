# Lean 4 Types

Static and dynamic typing inference narrowing and type computation.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Bidirectional checking

- Feature slug: `bidirectional-checking`
- Support: built in

Alternate between synthesizing types and checking expected types.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Implicit conversions

- Feature slug: `implicit-conversions`
- Support: built in

Insert a conversion selected by typing rules.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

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

## Singleton types

- Feature slug: `singleton-types`
- Support: built in

Identify a particular stable value in a type.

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
