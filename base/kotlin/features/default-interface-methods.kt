interface Greeter {
    fun name(): String
    fun welcome(): String = "Hello, ${name()}"
}

class PlainGreeter(private val person: String) : Greeter {
    override fun name(): String = person
}

class FormalGreeter(private val person: String) : Greeter {
    override fun name(): String = person
    override fun welcome(): String = "Greetings, Dr. ${name()}"
}

fun main() {
    println(PlainGreeter("Mia").welcome())
    println(FormalGreeter("Mia").welcome())
}
