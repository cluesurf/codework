# Kotlin Errors

Failure representation propagation cleanup and recovery protocols.

## Exception handling expressions

- Feature slug: `exception-handling-expressions`
- Support: built in

Compute a value from either a protected expression or an exception handler.

## Exception chaining

- Feature slug: `exception-chaining`
- Support: built in

Retain the triggering exception on a new failure.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.

## Assertions

- Feature slug: `assertions`
- Support: library

Check a condition at a program point.

## Result types

- Feature slug: `result-types`
- Support: library

Represent success and failure as tagged alternatives.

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

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.
