open class Animal(val species: String)
class Dog : Animal("dog")

interface Producer<out T> { fun read(): T }
interface Consumer<in T> { fun accept(value: T) }

fun main() {
    val dogProducer = object : Producer<Dog> { override fun read() = Dog() }
    val animalProducer: Producer<Animal> = dogProducer
    val animalConsumer = object : Consumer<Animal> {
        override fun accept(value: Animal) = println(value.species)
    }
    val dogConsumer: Consumer<Dog> = animalConsumer
    println(animalProducer.read().species)
    dogConsumer.accept(Dog())
}
