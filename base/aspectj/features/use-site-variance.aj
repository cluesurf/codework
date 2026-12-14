import java.util.ArrayList;
import java.util.List;

public class UseSiteVariance {
    static class Animal {}
    static class Dog extends Animal {}

    static <T> void copyItems(List<? extends T> source, List<? super T> destination) {
        for (T item : source) {
            destination.add(item);
        }
    }

    public static List<Animal> run() {
        List<Dog> dogs = List.of(new Dog());
        List<Animal> animals = new ArrayList<>();
        copyItems(dogs, animals);
        return animals;
    }
}
