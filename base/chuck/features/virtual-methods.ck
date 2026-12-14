class Animal {
    fun string sound() { return "..."; }
}
class Dog extends Animal {
    fun string sound() { return "woof"; }
}
class Cat extends Animal {
    fun string sound() { return "meow"; }
}

[new Dog, new Cat] @=> Animal pets[];
for (0 => int i; i < pets.size(); i++) {
    <<< pets[i].sound() >>>;
}
