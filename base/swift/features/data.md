# Swift Data

Composite structures algebraic sums memory layouts and properties.

## Niche memory optimization

- Feature slug: `niche-memory-optimization`
- Support: built in

Reuse invalid bit patterns of inner types to store enum discriminants with zero extra bytes.

## Property key paths

- Feature slug: `property-key-paths`
- Support: built in

Represent a checked path through properties as a reusable value.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Enums with associated values and exhaustive switch.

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

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

## Lazy fields

- Feature slug: `lazy-fields`
- Support: built in

Compute and cache a field on first demand.

## Named tuples

- Feature slug: `named-tuples`
- Support: built in

Provide field names alongside positional structure.

## Property observers

- Feature slug: `property-observers`
- Support: built in

Run code around changes to a stored property.

## Property wrappers

- Feature slug: `property-wrappers`
- Support: built in
- Reference: https://docs.swift.org/latest/documentation/the-swift-programming-language/attributes/

Attach reusable storage behavior to a property declaration.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Tagged unions

- Feature slug: `tagged-unions`
- Support: built in

Associate alternative specific payloads with tags.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Weak references

- Feature slug: `weak-references`
- Support: built in

Refer to an object without keeping it alive.
