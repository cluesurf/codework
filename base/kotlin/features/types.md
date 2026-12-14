# Kotlin Types

Static and dynamic typing inference narrowing and type computation.

## Flow narrowing

- Feature slug: `flow-narrowing`
- Support: built in

Refine known types along branches of control flow.

## Non-null assertions

- Feature slug: `non-null-assertions`
- Support: built in

Treat an optional value as present at an explicit use.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Non-nullable types by default with T?, safe calls ?., and Elvis ?:.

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

## Nullable types

- Feature slug: `nullable-types`
- Support: built in

Distinguish references that permit null.

## Optional chaining

- Feature slug: `optional-chaining`
- Support: built in

Skip a member access when its receiver is absent.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Static typing with smart casts and declaration-site variance.

```kotlin
fun formatEndpoint(host: String, port: Int): String =
    "https://$host:$port"
```

## Top type

- Feature slug: `top-type`
- Support: built in

Provide a common supertype for all values in a domain.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Local variable and expression-body type inference.

```kotlin
val ports = listOf(80, 443, 8080)
val secure = ports.filter { it == 443 }
```

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.
