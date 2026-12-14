# Haskell Types

Static and dynamic typing inference narrowing and type computation.

## Levity and representation polymorphism

- Feature slug: `levity-and-representation-polymorphism`
- Support: built in

Abstract polymorphic code over boxed unboxed and different-sized memory representations.

## Modes and layout kinds

- Feature slug: `modes-and-layout-kinds`
- Support: built in
- Reference: https://oxcaml.org/

Annotate types with locality uniqueness contention modes and unboxed register layouts.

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

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

## Distinct wrappers

- Feature slug: `distinct-wrappers`
- Support: built in

Give a representation a new static identity.

## Let polymorphism

- Feature slug: `let-polymorphism`
- Support: built in

Generalize eligible local definitions for use at several types.

## Literal types

- Feature slug: `literal-types`
- Support: built in

Use a particular literal as a type.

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
