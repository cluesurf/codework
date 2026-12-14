# Gleam Types

Static and dynamic typing inference narrowing and type computation.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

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
- Reference: https://tour.gleam.run

Option(a) with zero null anywhere in the language.

```rust
pub type PatchField(t) {
  Keep
  Clear
  Set(value: t)
}
```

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
- Reference: https://tour.gleam.run

Sound Hindley-Milner type inference with zero null.

```rust
pub fn format_endpoint(host: String, port: Int) -> String {
  "https://" <> host <> ":" <> int.to_string(port)
}
```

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
- Reference: https://tour.gleam.run

Full Hindley-Milner type inference across functions and bindings.

```rust
let ports = [80, 443, 8080]
let secure = list.filter(ports, fn(port) { port == 443 })
```

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: unsupported

Resolve untyped numeric constants using their destination type.
