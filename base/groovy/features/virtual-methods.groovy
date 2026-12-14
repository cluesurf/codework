class Animal {
    String sound() { 'silent' }
}

class Dog extends Animal {
    @Override String sound() { 'woof' }
}

class Cat extends Animal {
    @Override String sound() { 'meow' }
}

List<Animal> animals = [new Dog(), new Cat()]
List<String> sounds = animals.collect { Animal animal -> animal.sound() }
assert sounds == ['woof', 'meow']
println sounds
