# Scala Types

Static and dynamic typing inference narrowing and type computation.

## Match types

- Feature slug: `match-types`
- Support: built in
- Reference: https://docs.scala-lang.org/scala3/reference/new-types/match-types.html

Reduce a type by matching it against type patterns.

## Path dependent types

- Feature slug: `path-dependent-types`
- Support: built in

Make a member type depend on the particular enclosing value.

## Self types

- Feature slug: `self-types`
- Support: built in

Constrain the receiver required by a reusable trait.

## Bidirectional checking

- Feature slug: `bidirectional-checking`
- Support: built in

Alternate between synthesizing types and checking expected types.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Checked downcasts

- Feature slug: `checked-downcasts`
- Support: built in

Test runtime compatibility with a narrower type.

## Flow narrowing

- Feature slug: `flow-narrowing`
- Support: built in

Refine known types along branches of control flow.

## Implicit conversions

- Feature slug: `implicit-conversions`
- Support: built in

Insert a conversion selected by typing rules.

## Intersection types

- Feature slug: `intersection-types`
- Support: built in

Require several type constraints simultaneously.

## Literal types

- Feature slug: `literal-types`
- Support: built in

Use a particular literal as a type.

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

## Singleton types

- Feature slug: `singleton-types`
- Support: built in

Identify a particular stable value in a type.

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

## Type erasure

- Feature slug: `type-erasure`
- Support: built in

Remove selected static type information during translation.

## Type inference

- Feature slug: `type-inference`
- Support: built in

Deduce expression and declaration types without explicit annotations.

## Union types

- Feature slug: `union-types`
- Support: built in

Accept values from any listed alternative.

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.

## Capture checking

- Feature slug: `capture-checking`
- Support: workaround
- Reference: https://docs.scala-lang.org/scala3/reference/experimental/cc.html

Track captured capabilities and resource references statically in function and value types.
