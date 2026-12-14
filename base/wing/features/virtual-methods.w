class Animal {
  pub sound(): str {
    return "...";
  }
}

class Dog extends Animal {
  pub sound(): str { return "woof"; }
}

class Cat extends Animal {
  pub sound(): str { return "meow"; }
}

let animals: Array<Animal> = [new Dog(), new Cat()];
let sounds = MutArray<str>[];
for animal in animals { sounds.push(animal.sound()); }
assert(sounds.join(",") == "woof,meow");
