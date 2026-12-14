// kotlin-language-server and Gradle Kotlin DSL IDE tooling report
// hover signature `(name: String) -> String` and go-to-definition for `greet`.
fun greet(name: String): String = "Hello, $name!"

val message: String = greet("Ada")
println(message)
