class Dog
  def speak
    "woof"
  end
end

class Robot
  def speak
    "beep"
  end
end

def announce(speaker)
  speaker.speak
end

puts announce(Dog.new)
puts announce(Robot.new)
