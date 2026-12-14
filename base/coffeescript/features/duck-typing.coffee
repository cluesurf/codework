class Dog
  speak: -> "woof"

class Robot
  speak: -> "beep"

announce = (speaker) -> speaker.speak()
console.log announce(new Dog), announce(new Robot)
