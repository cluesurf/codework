class Dog
  speak: => "woof"

class Robot
  speak: => "beep"

announce = (speaker) -> speaker\speak!

print announce(Dog!), announce(Robot!)
