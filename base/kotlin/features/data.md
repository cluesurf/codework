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

## Inline value classes

- Feature slug: `inline-value-classes`
- Support: built in

Wrap a value with opportunities to avoid allocation.

## Property delegates

- Feature slug: `property-delegates`
- Support: built in

Route reads and writes through a separate object.

## Sealed hierarchies

- Feature slug: `sealed-hierarchies`
- Support: built in

Restrict which declarations may directly extend a type.
