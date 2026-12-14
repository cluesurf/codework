# Kotlin Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Argument spreading

- Feature slug: `argument-spreading`
- Support: built in

Expand a collection into argument positions.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## Callable objects

- Feature slug: `callable-objects`
- Support: built in

Dispatch ordinary call syntax to an object.

## Default arguments

- Feature slug: `default-arguments`
- Support: built in

Supply a value for an omitted parameter.

## Extension functions

- Feature slug: `extension-functions`
- Support: built in

Add call syntax to a type outside its definition.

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
- Reference: https://kotlinlang.org/docs/home.html

Optional named arguments and default values on every Kotlin function.

```kotlin
fun safeDivide(numerator: Int, denominator: Int): Int? =
    if (denominator == 0) null else numerator / denominator

val quotient = safeDivide(numerator = 42, denominator = 7)
```

Tradeoff: Java methods called from Kotlin do not expose parameter names unless compiled with metadata.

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

## Tail recursion checks

- Feature slug: `tail-recursion-checks`
- Support: built in

Require compilation of eligible self calls as loops.

## Trailing closures

- Feature slug: `trailing-closures`
- Support: built in

Place a final callable argument outside parentheses.

## Variadic parameters

- Feature slug: `variadic-parameters`
- Support: built in

Accept an arbitrary number of trailing arguments.
