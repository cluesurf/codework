# OCaml Types

Static and dynamic typing inference narrowing and type computation.

## Capture checking

- Feature slug: `capture-checking`
- Support: built in
- Reference: https://docs.scala-lang.org/scala3/reference/experimental/cc.html

Track captured capabilities and resource references statically in function and value types.

## Levity and representation polymorphism

- Feature slug: `levity-and-representation-polymorphism`
- Support: built in

Abstract polymorphic code over boxed unboxed and different-sized memory representations.

## Modes and layout kinds

- Feature slug: `modes-and-layout-kinds`
- Support: built in
- Reference: https://oxcaml.org/

Annotate types with locality uniqueness contention modes and unboxed register layouts.

## Self types

- Feature slug: `self-types`
- Support: built in

Constrain the receiver required by a reusable trait.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Let polymorphism

- Feature slug: `let-polymorphism`
- Support: built in

Generalize eligible local definitions for use at several types.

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

## Structural compatibility

- Feature slug: `structural-compatibility`
- Support: built in

Compare available members to decide compatibility.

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

## Value restriction

- Feature slug: `value-restriction`
- Support: built in

Limit generalization of potentially effectful expressions.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: unsupported

Resolve untyped numeric constants using their destination type.
