import java.util.ArrayList;
import java.util.List;

class UseSiteVariance {
    static class Animal {
        final String name;
        Animal(String name) { this.name = name; }
    }

    static class Dog extends Animal {
        Dog(String name) { super(name); }
    }

    //@ requires source != null && destination != null;
    static <T> void copyItems(List<? extends T> source, List<? super T> destination) {
        for (T item : source) {
            destination.add(item);
        }
    }

    public static void main(String[] args) {
        List<Dog> dogs = List.of(new Dog("Rex"));
        List<Animal> animals = new ArrayList<>();
        copyItems(dogs, animals);
        System.out.println(animals.get(0).name);
    }
}
