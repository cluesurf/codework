import ceylon.collection { ArrayList, MutableList }

class Animal(shared String name) {}
class Dog(String name) extends Animal(name) {}

void copyItems<T>(MutableList<out T> source, MutableList<in T> destination) {
    for (item in source) {
        destination.add(item);
    }
    // source.add(Dog("Max")); // Compile-time error: cannot write to out-projected list
}

shared void run() {
    value dogs = ArrayList<Dog> { Dog("Rex") };
    value animals = ArrayList<Animal>();
    copyItems<Dog>(dogs, animals);
    print([for (animal in animals) animal.name]);
}
