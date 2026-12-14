import groovy.transform.CompileStatic

@CompileStatic
class Animal {
    final String name
    Animal(String name) { this.name = name }
}

@CompileStatic
class Dog extends Animal {
    Dog(String name) { super(name) }
}

@CompileStatic
<T> void copyItems(List<? extends T> source, List<? super T> destination) {
    for (T item : source) {
        destination.add(item)
    }
}

List<Dog> dogs = [new Dog('Rex')]
List<Animal> animals = []
copyItems(dogs, animals)
assert animals.collect { it.name } == ['Rex']
println animals.collect { it.name }
