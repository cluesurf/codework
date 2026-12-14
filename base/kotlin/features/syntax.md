# Kotlin Syntax

Source grammar delimiters identifiers operators and notation.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Escaped identifiers

- Feature slug: `escaped-identifiers`
- Support: built in

Allow keywords to serve as names using special delimiters.

## Expression oriented grammar

- Feature slug: `expression-oriented-grammar`
- Support: built in

Allow blocks conditionals and loops to produce values without statement barriers.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://kotlinlang.org/docs/home.html

Curly-brace delimited blocks with optional semicolons.

```kotlin
fun isValidPort(port: Int): Boolean = port in 1..65535
```
