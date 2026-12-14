import java.util.List;

class VirtualMethods {
    static class Animal {
        //@ ensures \result != null;
        //@ pure
        String sound() { return "silent"; }
    }

    static final class Dog extends Animal {
        @Override String sound() { return "woof"; }
    }

    static final class Cat extends Animal {
        @Override String sound() { return "meow"; }
    }

    public static void main(String[] args) {
        List<Animal> animals = List.of(new Dog(), new Cat());
        for (Animal animal : animals) {
            System.out.println(animal.sound());
        }
    }
}
