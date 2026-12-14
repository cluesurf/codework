# Term Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## Default arguments

- Feature slug: `default-arguments`
- Support: built in

Supply a value for an omitted parameter.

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
- Reference: https://term.surf/guides

Explicit bind clauses checked against take parameter names.

```tree
load @term/base/console
  find log

task safe-divide
  take numerator, like number
  take denominator, like number
  have is-above denominator, 0
  like number
  back divide(numerator, denominator)

task boot
  like void
  save quotient
    safe-divide
      bind numerator, 42
      bind denominator, 7
  log '{quotient}'
```

Tradeoff: More verbose than positional calls for short arithmetic helpers, where concise foo(a, b) stays available.

## Nested functions

- Feature slug: `nested-functions`
- Support: built in

Declare a named function within another function.

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.

## Variadic parameters

- Feature slug: `variadic-parameters`
- Support: built in

Accept an arbitrary number of trailing arguments.
