import java.util.List;

public class VirtualMethods {
    static class Animal {
        String sound() { return "..."; }
    }
    static class Dog extends Animal {
        @Override String sound() { return "woof"; }
    }
    static class Cat extends Animal {
        @Override String sound() { return "meow"; }
    }

    public static List<String> run() {
        List<Animal> animals = List.of(new Dog(), new Cat());
        return animals.stream().map(Animal::sound).toList();
    }
}
