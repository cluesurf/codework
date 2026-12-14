// Gradle compiles Kotlin/JVM sources into portable .class bytecode artifacts
// executed on the managed JVM (./gradlew build && java -jar build/libs/hello.jar).
fun hello(): String = "Hello, Ada!"

println(hello())
