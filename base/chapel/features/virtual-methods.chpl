use List;

class Animal {
  proc sound(): string {
    return "...";
  }
}

class Dog : Animal {
  override proc sound(): string {
    return "woof";
  }
}

class Cat : Animal {
  override proc sound(): string {
    return "meow";
  }
}

var animals: list(owned Animal);
animals.pushBack(new owned Dog());
animals.pushBack(new owned Cat());

const sounds = [a in animals] a.sound();
assert(sounds[0] == "woof" && sounds[1] == "meow");
writeln(sounds);
