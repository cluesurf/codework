class Animal {
  virtual Str sound() { return "silent" }
}

class Dog : Animal {
  override Str sound() { return "woof" }
}

class Cat : Animal {
  override Str sound() { return "meow" }
}

class VirtualMethods {
  static Void main() {
    Animal[] animals := [Dog(), Cat()]
    sounds := animals.map |Animal animal -> Str| { animal.sound() }
    echo(sounds)
  }
}
