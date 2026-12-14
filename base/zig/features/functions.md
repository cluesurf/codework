# Zig Functions

Call protocols closures parameter passing and evaluation order.

## Compile time function specialization

- Feature slug: `compile-time-function-specialization`
- Support: built in

Generate specialized machine code for functions called with constant or type arguments.

## Uniform return value optimization

- Feature slug: `uniform-return-value-optimization`
- Support: built in

Guarantee elision of temporary copies when returning large values directly into caller storage.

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
