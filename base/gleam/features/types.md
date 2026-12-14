# Gleam Types

Static and dynamic typing inference narrowing and type computation.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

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

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://tour.gleam.run

Full Hindley-Milner type inference across functions and bindings.

```rust
let ports = [80, 443, 8080]
let secure = list.filter(ports, fn(port) { port == 443 })
```
