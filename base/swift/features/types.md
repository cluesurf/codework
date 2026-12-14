# Swift Types

Static and dynamic typing inference narrowing and type computation.

## Checked downcasts

- Feature slug: `checked-downcasts`
- Support: built in

Test runtime compatibility with a narrower type.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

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

## Optional chaining

- Feature slug: `optional-chaining`
- Support: built in

Skip a member access when its receiver is absent.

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

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Expression and closure type inference with explicit function signatures.

```swift
let ports = [80, 443, 8080]
let field: PatchField<String> = .set("ada")
```
