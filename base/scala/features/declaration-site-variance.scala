open class Animal(val species: String)
class Dog extends Animal("dog")

trait Producer[+T]:
  def read(): T

trait Consumer[-T]:
  def accept(value: T): Unit

@main def run(): Unit =
  val dogProducer: Producer[Dog] = () => new Dog
  val animalProducer: Producer[Animal] = dogProducer
  val animalConsumer: Consumer[Animal] = animal => println(animal.species)
  val dogConsumer: Consumer[Dog] = animalConsumer
  println(animalProducer.read().species)
  dogConsumer.accept(new Dog)
