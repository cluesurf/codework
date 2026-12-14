# Roc Types

Static and dynamic typing inference narrowing and type computation.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Exact closed record types

- Feature slug: `exact-closed-record-types`
- Support: built in

Reject unexpected extra fields when matching structural record types.

## Let polymorphism

- Feature slug: `let-polymorphism`
- Support: built in

Generalize eligible local definitions for use at several types.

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

## Structural compatibility

- Feature slug: `structural-compatibility`
- Support: built in

Compare available members to decide compatibility.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type inference

- Feature slug: `type-inference`
- Support: built in

Deduce expression and declaration types without explicit annotations.
