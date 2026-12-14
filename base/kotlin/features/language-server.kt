// Kotlin LSP reports hover signature (name: String) -> String
// and go-to-definition for greet across the workspace.
fun greet(name: String): String = "Hello, $name!"

fun main() {
    println(greet("Ada"))
}
