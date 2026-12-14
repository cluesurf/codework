[indent=4]

class Animal : Object
    def virtual sound () : string
        return "..."

class Dog : Animal
    def override sound () : string
        return "woof"

class Cat : Animal
    def override sound () : string
        return "meow"

init
    animals : array of Animal = {new Dog (), new Cat ()}
    for animal in animals
        print ("%s", animal.sound ())
