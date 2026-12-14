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

## Null safety

- Feature slug: `null-safety`
- Support: unsupported
- Reference: https://go.dev/doc/

Pointers, interfaces, slices, and maps allow nil with runtime panics.
