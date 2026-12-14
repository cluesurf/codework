# Go Functions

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

## First class functions

- Feature slug: `first-class-functions`
- Support: built in

Store pass and return callable values.

## Higher order functions

- Feature slug: `higher-order-functions`
- Support: built in

Accept or return functions.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Multiple results

- Feature slug: `multiple-results`
- Support: built in

Return several results through the call protocol.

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
- Reference: https://go.dev/doc/

Keyed struct literals.

```go
type DivideInput struct {
	Numerator   int
	Denominator int
}

func SafeDivide(in DivideInput) (int, bool) {
	if in.Denominator == 0 {
		return 0, false
	}
	return in.Numerator / in.Denominator, true
}

quotient, ok := SafeDivide(DivideInput{Numerator: 42, Denominator: 7})
```

## Default arguments

- Feature slug: `default-arguments`
- Support: unsupported

Supply a value for an omitted parameter.

## Operator overloading

- Feature slug: `operator-overloading`
- Support: unsupported

Define operator behavior for user types.

## Overload resolution

- Feature slug: `overload-resolution`
- Support: unsupported

Select a declaration by applicable parameter signatures.

## Proper tail recursion

- Feature slug: `proper-tail-recursion`
- Support: unsupported

Guarantee bounded continuation space for tail calls.
