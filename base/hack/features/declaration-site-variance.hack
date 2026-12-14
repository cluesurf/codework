class Animal {
  public function __construct(public string $species) {}
}
final class Dog extends Animal {
  public function __construct() { parent::__construct('dog'); }
}
interface Producer<+T> { public function read(): T; }
interface Consumer<-T> { public function accept(T $value): void; }

final class DogProducer implements Producer<Dog> {
  public function read(): Dog { return new Dog(); }
}
final class AnimalConsumer implements Consumer<Animal> {
  public function accept(Animal $value): void { echo $value->species . "\n"; }
}

function readSpecies(Producer<Animal> $producer): string {
  return $producer->read()->species;
}
function feedDog(Consumer<Dog> $consumer, Dog $dog): void {
  $consumer->accept($dog);
}

<<__EntryPoint>>
function main(): void {
  echo readSpecies(new DogProducer()) . "\n";
  feedDog(new AnimalConsumer(), new Dog());
}
