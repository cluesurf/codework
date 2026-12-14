# Kotlin Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Exhaustiveness checking

- Feature slug: `exhaustiveness-checking`
- Support: built in

Diagnose missing cases in a match.

## Literal patterns

- Feature slug: `literal-patterns`
- Support: built in

Select a branch by a constant value.

## Or patterns

- Feature slug: `or-patterns`
- Support: built in

Share a branch across alternative patterns.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Exhaustive when expressions over sealed types, ranges, and smart casts.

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

## Range patterns

- Feature slug: `range-patterns`
- Support: built in

Select values in a compile time interval.

## Type patterns

- Feature slug: `type-patterns`
- Support: built in

Test runtime type and bind a narrowed variable.

## Wildcard patterns

- Feature slug: `wildcard-patterns`
- Support: built in

Accept any input and discard it.
