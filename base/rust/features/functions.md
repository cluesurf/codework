# Rust Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## Callable objects

- Feature slug: `callable-objects`
- Support: built in

Dispatch ordinary call syntax to an object.

## Compile time function specialization

- Feature slug: `compile-time-function-specialization`
- Support: built in

Generate specialized machine code for functions called with constant or type arguments.

## First class functions

- Feature slug: `first-class-functions`
- Support: built in

Store pass and return callable values.

## Higher order functions

- Feature slug: `higher-order-functions`
- Support: built in

Accept or return functions.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Move closures

- Feature slug: `move-closures`
- Support: built in

Transfer captured values into a closure by value.

## Nested functions

- Feature slug: `nested-functions`
- Support: built in

Declare a named function within another function.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: built in

Define operator behavior for user types.

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.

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

## Default arguments

- Feature slug: `default-arguments`
- Support: unsupported

Supply a value for an omitted parameter.

## Overload resolution

- Feature slug: `overload-resolution`
- Support: unsupported

Select a declaration by applicable parameter signatures.

## Proper tail recursion

- Feature slug: `proper-tail-recursion`
- Support: unsupported

Guarantee bounded continuation space for tail calls.

## Variadic parameters

- Feature slug: `variadic-parameters`
- Support: unsupported

Accept an arbitrary number of trailing arguments.
