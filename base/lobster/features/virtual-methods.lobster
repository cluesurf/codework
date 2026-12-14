// Dynamic dispatch invokes subclass overrides on a base-typed vector
class Animal:
    def sound() -> string:
        return "..."

class Dog : Animal:
    def sound() -> string:
        return "woof"

class Cat : Animal:
    def sound() -> string:
        return "meow"

let pets: [Animal] = [Dog {}, Cat {}]
let sounds = map(pets) pet: pet.sound()
print(sounds)  // ["woof", "meow"]
