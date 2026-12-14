class Animal : Object {
    public virtual string sound () {
        return "...";
    }
}

class Dog : Animal {
    public override string sound () {
        return "woof";
    }
}

class Cat : Animal {
    public override string sound () {
        return "meow";
    }
}

void main () {
    Animal[] animals = { new Dog (), new Cat () };
    foreach (var animal in animals) {
        print ("%s\n", animal.sound ());
    }
}
