import java.util.List

class Animal {
    public val String name

    new(String name) {
        this.name = name
    }

    override String toString() {
        name
    }
}

class Dog extends Animal {
    new(String name) {
        super(name)
    }
}

class UseSiteVariance {
    def static <T> void copyItems(List<? extends T> source, List<? super T> destination) {
        for (item : source) {
            destination.add(item)
        }
        // source.add(new Dog("Max")) // compile error: cannot write to ? extends T
    }

    def static void main(String[] args) {
        val List<Dog> dogs = newArrayList(new Dog("Rex"))
        val List<Animal> animals = newArrayList
        copyItems(dogs, animals)
        println(animals) // [Rex]
    }
}
