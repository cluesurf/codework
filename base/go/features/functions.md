# Go Functions

Call protocols closures parameter passing and evaluation order.

## Call by value

- Feature slug: `call-by-value`
- Support: built in

Evaluate an argument and pass its value.

## Method receiver value vs pointer

- Feature slug: `method-receiver-value-vs-pointer`
- Support: built in

Distinguish methods receiving a value copy from methods receiving a mutable pointer.

## Multiple results

- Feature slug: `multiple-results`
- Support: built in

Return several results through the call protocol.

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
