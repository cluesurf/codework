class Dog {
  speak() {
    return 'woof'
  }
}

class Robot {
  speak() {
    return 'beep'
  }
}

function announce(speaker) {
  return speaker.speak()
}

console.log(announce(new Dog()))
console.log(announce(new Robot()))
