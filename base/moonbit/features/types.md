# MoonBit Types

Static and dynamic typing inference narrowing and type computation.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

## Distinct wrappers

- Feature slug: `distinct-wrappers`
- Support: built in

Give a representation a new static identity.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Null safety

- Feature slug: `null-safety`
- Support: built in

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Nullable types

- Feature slug: `nullable-types`
- Support: built in

Distinguish references that permit null.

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

## Type inference

- Feature slug: `type-inference`
- Support: built in

Deduce expression and declaration types without explicit annotations.

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.
