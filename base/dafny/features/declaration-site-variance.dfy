trait Animal {
  function Species(): string
}

class Dog extends Animal {
  constructor() {}
  function Species(): string { "dog" }
}

datatype Producer<+T> = Producer(read: () -> T)
datatype Consumer<-T> = Consumer(accept: T -> bool)

method Main() {
  var dog := new Dog();
  var dogProducer: Producer<Dog> := Producer(() => dog);
  var animalProducer: Producer<Animal> := dogProducer;
  var animalConsumer: Consumer<Animal> := Consumer(a => a.Species() == "dog");
  var dogConsumer: Consumer<Dog> := animalConsumer;
  assert animalProducer.read().Species() == "dog";
  assert dogConsumer.accept(dog);
  print animalProducer.read().Species(), ", ", dogConsumer.accept(dog), "\n";
}
