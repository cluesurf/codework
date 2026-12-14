open class Animal {
    open fun sound(): String = "silent"
}

class Dog : Animal() {
    override fun sound(): String = "woof"
}

class Cat : Animal() {
    override fun sound(): String = "meow"
}

fun main() {
    val animals: List<Animal> = listOf(Dog(), Cat())
    println(animals.map { it.sound() })
}
