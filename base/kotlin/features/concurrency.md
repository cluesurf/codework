# Kotlin Concurrency

Processes actors channels async tasks transactions and distribution.

## Async functions

- Feature slug: `async-functions`
- Support: built in

Define computations that may suspend while awaiting results.

## Async iteration

- Feature slug: `async-iteration`
- Support: library

Request successive stream elements asynchronously.

## Channels

- Feature slug: `channels`
- Support: library

Send typed values between concurrent computations.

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

## Threads

- Feature slug: `threads`
- Support: library

Create independently scheduled execution streams sharing memory.
