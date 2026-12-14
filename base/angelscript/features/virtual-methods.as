class Animal {
    string sound() const { return "..."; }
}

class Dog : Animal {
    string sound() const override { return "woof"; }
}

class Cat : Animal {
    string sound() const override { return "meow"; }
}

void main() {
    array<Animal@> animals = { Dog(), Cat() };
    print(animals[0].sound() + "," + animals[1].sound() + "\n");
}
