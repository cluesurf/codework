# Go Data

Composite structures algebraic sums memory layouts and properties.

## Anonymous records

- Feature slug: `anonymous-records`
- Support: built in

Construct a structural record without declaring a named type.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Enums

- Feature slug: `enums`
- Support: workaround

Declare named alternatives.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: unsupported
- Reference: https://go.dev/doc/

Not built in, simulated via unexported interface methods or struct flags.

```go
type PatchField[T any] struct {
	Present bool
	Null    bool
	Value   T
}
```

## Tuples

- Feature slug: `tuples`
- Support: unsupported

Group positional values of potentially different types.
