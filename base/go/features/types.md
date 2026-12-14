# Go Types

Static and dynamic typing inference narrowing and type computation.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Checked downcasts

- Feature slug: `checked-downcasts`
- Support: built in

Test runtime compatibility with a narrower type.

## Distinct wrappers

- Feature slug: `distinct-wrappers`
- Support: built in

Give a representation a new static identity.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://go.dev/doc/

Static typing with structural interfaces.

```go
type Formatter interface {
	Format() string
}

type Release struct {
	Tag string
}

func (r Release) Format() string {
	return "v" + r.Tag
}
```

## Structural compatibility

- Feature slug: `structural-compatibility`
- Support: built in

Compare available members to decide compatibility.

## Top type

- Feature slug: `top-type`
- Support: built in

Provide a common supertype for all values in a domain.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://go.dev/doc/

Short variable declarations (:=) and generic call-site inference.

```go
ports := []int{80, 443, 8080}
count := len(ports)
```

## Implicit conversions

- Feature slug: `implicit-conversions`
- Support: unsupported

Insert a conversion selected by typing rules.

## Null safety

- Feature slug: `null-safety`
- Support: unsupported
- Reference: https://go.dev/doc/

Pointers, interfaces, slices, and maps allow nil with runtime panics.

## Union types

- Feature slug: `union-types`
- Support: unsupported

Accept values from any listed alternative.
