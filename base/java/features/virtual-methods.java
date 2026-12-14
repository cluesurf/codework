import java.util.List;

public class VirtualMethods {
    static class Animal {
        String sound() { return "silent"; }
    }

    static class Dog extends Animal {
        @Override String sound() { return "woof"; }
    }

    static class Cat extends Animal {
        @Override String sound() { return "meow"; }
    }

    public static void main(String[] args) {
        List<Animal> animals = List.of(new Dog(), new Cat());
        animals.forEach(animal -> System.out.println(animal.sound()));
    }
}
