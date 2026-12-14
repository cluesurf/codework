// Transpile Kotlin to readable JavaScript with Kotlin/JS:
// ./gradlew jsBrowserProductionWebpack
// node build/dist/js/productionExecutable/app.js

fun greet(name: String): String = "Hello, $name!"

fun main() {
    println(greet("Ada"))
}
