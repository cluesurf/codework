# Python Functions

Call protocols closures parameter passing and evaluation order.

## Anonymous functions

- Feature slug: `anonymous-functions`
- Support: built in

Define a function directly inside an expression.

## Argument spreading

- Feature slug: `argument-spreading`
- Support: built in

Expand a collection into argument positions.

## Callable objects

- Feature slug: `callable-objects`
- Support: built in

Dispatch ordinary call syntax to an object.

## Default arguments

- Feature slug: `default-arguments`
- Support: built in

Supply a value for an omitted parameter.

## First class functions

- Feature slug: `first-class-functions`
- Support: built in

Store pass and return callable values.

## Keyword only parameters

- Feature slug: `keyword-only-parameters`
- Support: built in

Require explicit names for selected arguments.

## Named arguments

- Feature slug: `named-arguments`
- Support: built in
- Reference: https://docs.python.org/3/

Optional by default, enforceable via keyword-only * separator.

```python
def safe_divide(*, numerator: int, denominator: int) -> float:
    if denominator == 0:
        raise ValueError("denominator must be nonzero")
    return numerator / denominator

quotient = safe_divide(numerator=42, denominator=7)
```

Tradeoff: Punctuation markers / and * inside parameter lists are non-obvious to beginners.

## Nested functions

- Feature slug: `nested-functions`
- Support: built in

Declare a named function within another function.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: built in

Define operator behavior for user types.

## Positional only parameters

- Feature slug: `positional-only-parameters`
- Support: built in

Hide parameter names from callers.

## Short circuit logic

- Feature slug: `short-circuit-logic`
- Support: built in

Skip the right operand when the left decides the result.
