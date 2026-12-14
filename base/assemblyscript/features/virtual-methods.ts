export class Animal {
  sound(): string {
    return "silent";
  }
}

export class Dog extends Animal {
  sound(): string {
    return "woof";
  }
}

export class Cat extends Animal {
  sound(): string {
    return "meow";
  }
}

export function collectSounds(animals: Array<Animal>): Array<string> {
  const sounds = new Array<string>(animals.length);
  for (let index: i32 = 0; index < animals.length; index++) {
    sounds[index] = animals[index].sound();
  }
  return sounds;
}

const sounds = collectSounds([new Dog(), new Cat()]);
assert(sounds[0] == "woof" && sounds[1] == "meow");
