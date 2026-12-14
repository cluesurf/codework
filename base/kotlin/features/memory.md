# Kotlin Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://kotlinlang.org/docs/home.html

Garbage-collected across JVM, Native, JS, and WasmGC targets.

```kotlin
val entries = mapOf("http" to 80, "https" to 443)
```
