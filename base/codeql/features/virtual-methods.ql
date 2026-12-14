class Animal extends string {
  Animal() { this = "dog" or this = "cat" }
  string sound() { result = "..." }
}

class Dog extends Animal {
  Dog() { this = "dog" }
  override string sound() { result = "woof" }
}

class Cat extends Animal {
  Cat() { this = "cat" }
  override string sound() { result = "meow" }
}

from Animal a
select a, a.sound()
