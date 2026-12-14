open class Animal(val name: String)
class Dog(name: String) : Animal(name)

fun <T> copyItems(source: MutableList<out T>, destination: MutableList<in T>) {
    for (item in source) {
        destination.add(item)
    }
}

fun main() {
    val dogs = mutableListOf(Dog("Rex"))
    val animals = mutableListOf<Animal>()
    copyItems(dogs, animals)
    println(animals.map { it.name })
}
