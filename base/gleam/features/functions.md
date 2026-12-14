# Gleam Functions

Call protocols closures parameter passing and evaluation order.

## Named arguments

- Feature slug: `named-arguments`
- Support: built in
- Reference: https://tour.gleam.run

Optional external argument labels reorderable at call sites.

```rust
pub fn divide(numerator a: Int, denominator b: Int) -> Result(Int, Nil) {
  case b {
    0 -> Error(Nil)
    _ -> Ok(a / b)
  }
}

let quotient = divide(denominator: 7, numerator: 42)
```

Tradeoff: Optional labels do not prevent positional argument swaps unless a caller opts into naming them.
