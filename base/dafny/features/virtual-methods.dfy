trait Animal {
  function Sound(): string
}

class Dog extends Animal {
  constructor() {}
  function Sound(): string { "woof" }
}

class Cat extends Animal {
  constructor() {}
  function Sound(): string { "meow" }
}

method Main() {
  var dog := new Dog();
  var cat := new Cat();
  var animals: seq<Animal> := [dog, cat];
  var sounds := seq(|animals|, i requires 0 <= i < |animals| => animals[i].Sound());
  assert sounds == ["woof", "meow"];
  print sounds, "\n";
}
