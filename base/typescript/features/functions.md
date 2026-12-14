# TypeScript Functions

Call protocols closures parameter passing and evaluation order.

## Argument spreading

- Feature slug: `argument-spreading`
- Support: built in

Expand a collection into argument positions.

## First class functions

- Feature slug: `first-class-functions`
- Support: built in

Store pass and return callable values.

## Higher order functions

- Feature slug: `higher-order-functions`
- Support: built in

Accept or return functions.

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
