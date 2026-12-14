class Dog {
  construct new() {}
  speak() { "woof" }
}

class Robot {
  construct new() {}
  speak() { "beep" }
}

var announce = Fn.new { |speaker| speaker.speak() }
System.print(announce.call(Dog.new()))
System.print(announce.call(Robot.new()))
