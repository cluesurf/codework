type
  Animal = ref object of RootObj
  Dog = ref object of Animal
  Cat = ref object of Animal

method sound(animal: Animal): string {.base.} = "..."
method sound(dog: Dog): string = "woof"
method sound(cat: Cat): string = "meow"

let animals: seq[Animal] = @[Animal(Dog()), Animal(Cat())]
var sounds: seq[string] = @[]
for animal in animals:
  sounds.add(animal.sound())
echo sounds
