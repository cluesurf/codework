class Animal {
    public function new() {}

    public function sound():String {
        return "...";
    }
}

class Dog extends Animal {
    public override function sound():String {
        return "woof";
    }
}

class Cat extends Animal {
    public override function sound():String {
        return "meow";
    }
}

class Main {
    static function main() {
        final animals:Array<Animal> = [new Dog(), new Cat()];
        final sounds = animals.map(animal -> animal.sound());
        trace(sounds);
    }
}
