class Animal
  def sound : String
    "..."
  end
end

class Dog < Animal
  def sound : String
    "woof"
  end
end

class Cat < Animal
  def sound : String
    "meow"
  end
end

animals = [Dog.new, Cat.new] of Animal
puts animals.map(&.sound).inspect
