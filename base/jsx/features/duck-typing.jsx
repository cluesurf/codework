export class Dog {
  speak() {
    return 'woof'
  }
}

export class Robot {
  speak() {
    return 'beep'
  }
}

export function announce(speaker) {
  return speaker.speak()
}

export function SpeakerList() {
  return <p>{`${announce(new Dog())} / ${announce(new Robot())}`}</p>
}
