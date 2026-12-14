# Rust Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Compile time function specialization

- Feature slug: `compile-time-function-specialization`
- Support: built in

Generate specialized machine code for functions called with constant or type arguments.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Move closures

- Feature slug: `move-closures`
- Support: built in

Transfer captured values into a closure by value.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: built in

Define operator behavior for user types.

## Uniform return value optimization

- Feature slug: `uniform-return-value-optimization`
- Support: built in

Guarantee elision of temporary copies when returning large values directly into caller storage.

## Named arguments

- Feature slug: `named-arguments`
- Support: workaround
- Reference: https://doc.rust-lang.org/book/

Positional functions only with parameter structs for named inputs.

```rust
struct DivideInput {
    numerator: i64,
    denominator: i64,
}

fn divide(input: DivideInput) -> Option<i64> {
    if input.denominator == 0 { return None; }
    Some(input.numerator / input.denominator)
}

let quotient = divide(DivideInput { numerator: 42, denominator: 7 });
```
