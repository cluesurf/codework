# Swift Types

Static and dynamic typing inference narrowing and type computation.

## Self types

- Feature slug: `self-types`
- Support: built in

Constrain the receiver required by a reusable trait.

## Bidirectional checking

- Feature slug: `bidirectional-checking`
- Support: built in

Alternate between synthesizing types and checking expected types.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Checked downcasts

- Feature slug: `checked-downcasts`
- Support: built in

Test runtime compatibility with a narrower type.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Non-null assertions

- Feature slug: `non-null-assertions`
- Support: built in

Treat an optional value as present at an explicit use.

## Null coalescing

- Feature slug: `null-coalescing`
- Support: built in

Provide a fallback specifically for absence.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Explicit Optional<T> (T?) unwrapped with if let or guard let.

```swift
enum PatchField<T> {
    case keep
    case clear
    case set(T)
}

struct UserPatch {
    let nickname: PatchField<String>
}
```

## Nullable types

- Feature slug: `nullable-types`
- Support: built in

Distinguish references that permit null.

## Optional chaining

- Feature slug: `optional-chaining`
- Support: built in

Skip a member access when its receiver is absent.

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Static type system with bidirectional inference.

```swift
struct Endpoint {
    let host: String
    let port: UInt16
}

func format(_ target: Endpoint) -> String {
    "https://\(target.host):\(target.port)"
}
```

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
- Reference: https://docs.swift.org/swift-book/

Expression and closure type inference with explicit function signatures.

```swift
let ports = [80, 443, 8080]
let field: PatchField<String> = .set("ada")
```

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.

## Implicit conversions

- Feature slug: `implicit-conversions`
- Support: unsupported

Insert a conversion selected by typing rules.

## Union types

- Feature slug: `union-types`
- Support: unsupported

Accept values from any listed alternative.
