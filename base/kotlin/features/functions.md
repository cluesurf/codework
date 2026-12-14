# Kotlin Functions

Call protocols closures parameter passing and evaluation order.

## Default arguments

- Feature slug: `default-arguments`
- Support: built in

Supply a value for an omitted parameter.

## Extension functions

- Feature slug: `extension-functions`
- Support: built in

Add call syntax to a type outside its definition.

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

## Trailing closures

- Feature slug: `trailing-closures`
- Support: built in

Place a final callable argument outside parentheses.
