# Kotlin Binding

Variable scoping assignment destructuring and lexical visibility.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: built in

Forbid reassignment of a bound name.

## Implicit receiver

- Feature slug: `implicit-receiver`
- Support: built in

Resolve member names against an enclosing object.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: workaround
- Reference: https://kotlinlang.org/docs/home.html

Distinct val (read-only) and var (mutable) keywords with read-only collection views.

```kotlin
val defaultPort = 8080
val ports: List<Int> = listOf(80, 443)
var activePort = defaultPort
```
