# Swift Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Exhaustiveness checking

- Feature slug: `exhaustiveness-checking`
- Support: built in

Diagnose missing cases in a match.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Exhaustive switch over enums, tuples, ranges, and where guards.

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

## Range patterns

- Feature slug: `range-patterns`
- Support: built in

Select values in a compile time interval.
