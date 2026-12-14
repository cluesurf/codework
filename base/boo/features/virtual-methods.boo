import System.Collections.Generic

class Animal:
    virtual def sound() as string:
        return "silent"

class Dog(Animal):
    override def sound() as string:
        return "woof"

class Cat(Animal):
    override def sound() as string:
        return "meow"

animals = List[of Animal]()
animals.Add(Dog())
animals.Add(Cat())
sounds = array(animal.sound() for animal in animals)
print(join(sounds, ", "))  # woof, meow
