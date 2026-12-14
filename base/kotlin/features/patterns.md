# Kotlin Patterns

Structural matching guards exhaustiveness and custom recognizers.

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
