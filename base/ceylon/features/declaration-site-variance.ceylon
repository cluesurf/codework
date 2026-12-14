class Animal(shared String species) {}
class Dog(shared String name) extends Animal("dog") {}

interface Producer<out T> {
    shared formal T read();
}

interface Consumer<in T> {
    shared formal void accept(T item);
}

class DogProducer() satisfies Producer<Dog> {
    shared actual Dog read() => Dog("Rex");
}

class AnimalConsumer() satisfies Consumer<Animal> {
    shared actual void accept(Animal item) {
        print("accepted ``item.species``");
    }
}

shared void run() {
    Producer<Animal> producer = DogProducer();
    print(producer.read().species);
    Consumer<Dog> consumer = AnimalConsumer();
    consumer.accept(Dog("Rex"));
    // Producer<Dog> invalid = AnimalProducer(); // Compile-time variance error
}
