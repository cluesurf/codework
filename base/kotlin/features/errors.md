# Kotlin Errors

Failure representation propagation cleanup and recovery protocols.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: workaround
- Reference: https://kotlinlang.org/docs/home.html

Unchecked JVM exceptions by default with sealed Result types by convention.

```kotlin
sealed interface PortResult {
    data class Ok(val port: UShort) : PortResult
    data object InvalidNumber : PortResult
    data object OutOfRange : PortResult
}

fun parsePort(raw: String): PortResult {
    val parsed = raw.toIntOrNull() ?: return PortResult.InvalidNumber
    if (parsed !in 1..65535) return PortResult.OutOfRange
    return PortResult.Ok(parsed.toUShort())
}
```
