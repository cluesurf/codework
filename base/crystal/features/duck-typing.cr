class Dog
  def speak : String
    "woof"
  end
end

class Robot
  def speak : String
    "beep"
  end
end

def announce(speaker) : String
  speaker.speak
end

puts announce(Dog.new)
puts announce(Robot.new)
