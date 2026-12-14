// Shared commonMain module compiled to JVM, JS, Wasm, and Native targets
fun greet(name: String): String = "Hello, $name!"

fun main() {
    println(greet("Ada"))
}
