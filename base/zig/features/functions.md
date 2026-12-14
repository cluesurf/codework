# Zig Functions

Call protocols closures parameter passing and evaluation order.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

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

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.

## Uniform return value optimization

- Feature slug: `uniform-return-value-optimization`
- Support: built in

Guarantee elision of temporary copies when returning large values directly into caller storage.

## Default arguments

- Feature slug: `default-arguments`
- Support: workaround

Supply a value for an omitted parameter.

## Named arguments

- Feature slug: `named-arguments`
- Support: workaround
- Reference: https://ziglang.org/documentation/master/

Anonymous struct literals .{ .field = value }.

```rust
const DivideInput = struct { numerator: i64, denominator: i64 };

fn divide(input: DivideInput) ?i64 {
    if (input.denominator == 0) return null;
    return @divTrunc(input.numerator, input.denominator);
}

const quotient = divide(.{ .numerator = 42, .denominator = 7 });
```

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: unsupported

Define a function directly inside an expression.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: unsupported

Define operator behavior for user types.

## Overload resolution

- Feature slug: `overload-resolution`
- Support: unsupported

Select a declaration by applicable parameter signatures.
