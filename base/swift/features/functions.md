# Swift Functions

Call protocols closures parameter passing and evaluation order.

## Numbered block parameters

- Feature slug: `numbered-block-parameters`
- Support: built in

Refer to block arguments by position without declaring parameter names.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Autoclosures

- Feature slug: `autoclosures`
- Support: built in

Implicitly wrap an argument expression in a closure.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## Callable objects

- Feature slug: `callable-objects`
- Support: built in

Dispatch ordinary call syntax to an object.

## Capture lists

- Feature slug: `capture-lists`
- Support: built in

Choose which bindings a closure captures and how.

## Copy in copy out

- Feature slug: `copy-in-copy-out`
- Support: built in

Initialize local parameter storage and copy its final value back.

## Default arguments

- Feature slug: `default-arguments`
- Support: built in

Supply a value for an omitted parameter.

## Extension functions

- Feature slug: `extension-functions`
- Support: built in

Add call syntax to a type outside its definition.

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

## Inout exclusive parameters

- Feature slug: `inout-exclusive-parameters`
- Support: built in

Mutate a caller value in place through an explicit exclusive parameter mode.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Multiple results

- Feature slug: `multiple-results`
- Support: built in

Return several results through the call protocol.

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

## Operator overloading

- Feature slug: `operator-overloading`
- Support: built in

Define operator behavior for user types.

## Overload resolution

- Feature slug: `overload-resolution`
- Support: built in

Select a declaration by applicable parameter signatures.

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.

## Trailing closures

- Feature slug: `trailing-closures`
- Support: built in

Place a final callable argument outside parentheses.

## Variadic parameters

- Feature slug: `variadic-parameters`
- Support: built in

Accept an arbitrary number of trailing arguments.

## Proper tail recursion

- Feature slug: `proper-tail-recursion`
- Support: unsupported

Guarantee bounded continuation space for tail calls.
