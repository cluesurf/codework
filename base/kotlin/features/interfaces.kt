interface Greeter {
    fun greet(name: String): String
}

class FriendlyGreeter : Greeter {
    override fun greet(name: String): String = "Hello, $name!"
}

fun main() {
    val greeter: Greeter = FriendlyGreeter()
    println(greeter.greet("Ada"))
}
