import std.algorithm : map;
import std.array : array;
import std.stdio : writeln;

class Animal {
    string sound() const {
        return "...";
    }
}

class Dog : Animal {
    override string sound() const {
        return "woof";
    }
}

class Cat : Animal {
    override string sound() const {
        return "meow";
    }
}

void main() {
    Animal[] animals = [new Dog(), new Cat()];
    writeln(animals.map!(animal => animal.sound()).array);
}
