# Swift Functions

Call protocols closures parameter passing and evaluation order.

## Autoclosures

- Feature slug: `autoclosures`
- Support: built in

Implicitly wrap an argument expression in a closure.

## Capture lists

- Feature slug: `capture-lists`
- Support: built in

Choose which bindings a closure captures and how.

## Copy in copy out

- Feature slug: `copy-in-copy-out`
- Support: built in

Initialize local parameter storage and copy its final value back.

## External labels

- Feature slug: `external-labels`
- Support: built in

Give call sites labels distinct from local parameter names.

## Inout exclusive parameters

- Feature slug: `inout-exclusive-parameters`
- Support: built in

Mutate a caller value in place through an explicit exclusive parameter mode.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Named arguments

- Feature slug: `named-arguments`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Required external argument labels by default.

```swift
func divide(numerator: Int, by denominator: Int) -> Int? {
    guard denominator != 0 else { return nil }
    return numerator / denominator
}

let quotient = divide(numerator: 42, by: 7)
```

Tradeoff: Requires writing _ explicitly whenever a designer wants a positional call.

## Nested functions

- Feature slug: `nested-functions`
- Support: built in

Declare a named function within another function.

## Overload resolution

- Feature slug: `overload-resolution`
- Support: built in

Select a declaration by applicable parameter signatures.

## Trailing closures

- Feature slug: `trailing-closures`
- Support: built in

Place a final callable argument outside parentheses.
