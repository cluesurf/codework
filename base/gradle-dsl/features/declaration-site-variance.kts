open class Animal(val species: String)
class Dog : Animal("dog")

interface Producer<out T> {
    fun read(): T
}

interface Consumer<in T> {
    fun accept(value: T)
}

val dogProducer: Producer<Dog> = object : Producer<Dog> {
    override fun read(): Dog = Dog()
}
val animalProducer: Producer<Animal> = dogProducer

val animalConsumer: Consumer<Animal> = object : Consumer<Animal> {
    override fun accept(value: Animal) = println("accepted ${value.species}")
}
val dogConsumer: Consumer<Dog> = animalConsumer

println(animalProducer.read().species)
dogConsumer.accept(Dog())
// val invalidProducer: Producer<Dog> = animalProducer // compile-time variance error
