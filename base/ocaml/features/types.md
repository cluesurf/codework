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

## Let polymorphism

- Feature slug: `let-polymorphism`
- Support: built in

Generalize eligible local definitions for use at several types.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://ocaml.org/docs

Prevent unchecked null dereferences through non-null types or explicit optionals.

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://ocaml.org/docs

Check expression types before execution.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://ocaml.org/docs

Deduce expression and declaration types without explicit annotations.

## Value restriction

- Feature slug: `value-restriction`
- Support: built in

Limit generalization of potentially effectful expressions.
