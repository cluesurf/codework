# TypeScript Functions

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

## Named arguments

- Feature slug: `named-arguments`
- Support: workaround
- Reference: https://www.typescriptlang.org/docs/

Destructured object literal parameter idiom.

```typescript
function safeDivide({
  numerator,
  denominator,
}: {
  numerator: number
  denominator: number
}): number | null {
  if (denominator === 0) return null
  return numerator / denominator
}

const quotient = safeDivide({ numerator: 42, denominator: 7 })
```

## Overload resolution

- Feature slug: `overload-resolution`
- Support: workaround

Select a declaration by applicable parameter signatures.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: unsupported

Define operator behavior for user types.
