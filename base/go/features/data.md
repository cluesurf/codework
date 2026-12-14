# Go Data

Composite structures algebraic sums memory layouts and properties.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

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
