# Kotlin Data

Composite structures algebraic sums memory layouts and properties.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

sealed interface and sealed class hierarchies with exhaustive when.

```kotlin
sealed interface PatchField<out T> {
    data object Keep : PatchField<Nothing>
    data object Clear : PatchField<Nothing>
    data class Set<T>(val value: T) : PatchField<T>
}

fun applyPatch(current: String?, patch: PatchField<String>): String? = when (patch) {
    PatchField.Keep -> current
    PatchField.Clear -> null
    is PatchField.Set -> patch.value
}
```

Tradeoff: More verbose than ML-family one-line variant declarations.

## Data classes and derived records

- Feature slug: `data-classes-and-derived-records`
- Support: built in

Automatically synthesize equality hashing copying and formatting for value records.

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

## Inline value classes

- Feature slug: `inline-value-classes`
- Support: built in

Wrap a value with opportunities to avoid allocation.

## Lazy fields

- Feature slug: `lazy-fields`
- Support: built in

Compute and cache a field on first demand.

## Property delegates

- Feature slug: `property-delegates`
- Support: built in

Route reads and writes through a separate object.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Sealed hierarchies

- Feature slug: `sealed-hierarchies`
- Support: built in

Restrict which declarations may directly extend a type.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Property observers

- Feature slug: `property-observers`
- Support: library

Run code around changes to a stored property.

## Tuples

- Feature slug: `tuples`
- Support: library

Group positional values of potentially different types.
