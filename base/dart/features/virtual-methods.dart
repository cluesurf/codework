class Animal {
  String sound() => 'silent';
}

class Dog extends Animal {
  @override
  String sound() => 'woof';
}

class Cat extends Animal {
  @override
  String sound() => 'meow';
}

void main() {
  final List<Animal> animals = [Dog(), Cat()];
  print([for (final animal in animals) animal.sound()]);
}
