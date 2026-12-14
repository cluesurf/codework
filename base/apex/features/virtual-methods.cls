public class AnimalDemo {
    public virtual class Animal {
        public virtual String sound() { return '...'; }
    }
    public class Dog extends Animal {
        public override String sound() { return 'woof'; }
    }
    public class Cat extends Animal {
        public override String sound() { return 'meow'; }
    }
    public static List<String> chorus() {
        List<Animal> animals = new List<Animal>{ new Dog(), new Cat() };
        List<String> sounds = new List<String>();
        for (Animal a : animals) { sounds.add(a.sound()); }
        return sounds;
    }
}
