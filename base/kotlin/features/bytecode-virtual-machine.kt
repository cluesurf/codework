// Compile to portable JVM bytecode and execute on the managed VM:
// kotlinc bytecode-virtual-machine.kt -include-runtime -d hello.jar
// java -jar hello.jar

fun greet(name: String): String = "Hello, $name!"

fun main() {
    println(greet("Ada"))
}
