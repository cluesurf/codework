# Modula-3 Types

Static and dynamic typing inference narrowing and type computation.

## Partial revelation

- Feature slug: `partial-revelation`
- Support: built in

Expose selected facts about an otherwise opaque type.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

## Checked downcasts

- Feature slug: `checked-downcasts`
- Support: built in

Test runtime compatibility with a narrower type.

## Non-empty and bounded numeric types

- Feature slug: `non-empty-and-bounded-numeric-types`
- Support: built in

Constrain integer ranges or non-empty intervals directly within declared types.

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

## Top type

- Feature slug: `top-type`
- Support: built in

Provide a common supertype for all values in a domain.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Null safety

- Feature slug: `null-safety`
- Support: unsupported

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Type inference

- Feature slug: `type-inference`
- Support: unsupported

Deduce expression and declaration types without explicit annotations.
