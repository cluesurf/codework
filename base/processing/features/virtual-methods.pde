class Animal {
  String sound() { return "..."; }
}

class Dog extends Animal {
  String sound() { return "woof"; }
}

class Cat extends Animal {
  String sound() { return "meow"; }
}

String[] chorus() {
  Animal[] pets = { new Dog(), new Cat() };
  return new String[] { pets[0].sound(), pets[1].sound() };
}
