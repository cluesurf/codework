# Kotlin Concurrency

Processes actors channels async tasks transactions and distribution.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library
- Reference: https://kotlinlang.org/docs/home.html

Language suspend functions paired with official kotlinx.coroutines structured scopes.

```kotlin
suspend fun fetchBoth(a: String, b: String): Pair<String, String> = coroutineScope {
    val left = async { fetch(a) }
    val right = async { fetch(b) }
    left.await() to right.await()
}
```
