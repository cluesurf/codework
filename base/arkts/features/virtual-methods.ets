export class Animal {
  sound(): string {
    return "...";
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

const animals: Animal[] = [new Dog(), new Cat()];
const sounds: string[] = animals.map((animal: Animal): string => animal.sound());
console.log(sounds);
