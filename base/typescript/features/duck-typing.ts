export class Dog {
  speak(): string {
    return 'woof'
  }
}

export class Robot {
  speak(): string {
    return 'beep'
  }
}

export function announce(speaker: { speak(): string }): string {
  return speaker.speak()
}

console.log(announce(new Dog()))
console.log(announce(new Robot()))
