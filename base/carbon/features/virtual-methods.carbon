library "virtual_methods";

base class Animal {
  virtual fn Sound[self: Self]() -> String {
    return "silent";
  }
}

class Dog {
  extend base: Animal;

  impl fn Sound[self: Self]() -> String {
    return "woof";
  }
}

class Cat {
  extend base: Animal;

  impl fn Sound[self: Self]() -> String {
    return "meow";
  }
}

fn SpeakAll(first: Animal*, second: Animal*) -> (String, String) {
  return (first->Sound(), second->Sound());
}
