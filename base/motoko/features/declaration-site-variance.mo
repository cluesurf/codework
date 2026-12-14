// Motoko infers structural variance from type-parameter positions
// rather than explicit declaration-site out/in annotations.
type Animal = { species : Text };
type Dog = { species : Text; bark : () -> Text };

// T in output position makes Producer<T> covariant: Producer<Dog> <: Producer<Animal>.
type Producer<T> = { read : () -> T };

// T in input position makes Consumer<T> contravariant: Consumer<Animal> <: Consumer<Dog>.
type Consumer<T> = { accept : T -> () };

let dog : Dog = { species = "dog"; bark = func() : Text { "woof" } };
let dogProducer : Producer<Dog> = { read = func() : Dog { dog } };
let animalProducer : Producer<Animal> = dogProducer;

var lastSeen : Text = "";
let animalConsumer : Consumer<Animal> = {
  accept = func(animal : Animal) { lastSeen := animal.species };
};
let dogConsumer : Consumer<Dog> = animalConsumer;
dogConsumer.accept(dog);

assert (animalProducer.read().species == "dog");
assert (lastSeen == "dog");
// let badProducer : Producer<Dog> = animalProducer; // compile error
