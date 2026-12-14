# Gleam Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## External labels

- Feature slug: `external-labels`
- Support: built in

Give call sites labels distinct from local parameter names.

## First class functions

- Feature slug: `first-class-functions`
- Support: built in

Store pass and return callable values.

## Higher order functions

- Feature slug: `higher-order-functions`
- Support: built in

Accept or return functions.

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

## Partial application

- Feature slug: `partial-application`
- Support: built in

Fix some arguments and return a residual function.

## Placeholder arguments

- Feature slug: `placeholder-arguments`
- Support: built in

Mark omitted argument positions to construct a function.

## Proper tail recursion

- Feature slug: `proper-tail-recursion`
- Support: built in

Guarantee bounded continuation space for tail calls.

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.

## Default arguments

- Feature slug: `default-arguments`
- Support: unsupported

Supply a value for an omitted parameter.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: unsupported

Define operator behavior for user types.
