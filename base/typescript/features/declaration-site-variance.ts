export interface Animal {
  readonly species: string
}

export interface Dog extends Animal {
  readonly species: 'dog'
  bark(): string
}

export interface Producer<out T> {
  read(): T
}

export interface Consumer<in T> {
  accept(value: T): void
}

const dogProducer: Producer<Dog> = {
  read: () => ({ species: 'dog', bark: () => 'woof' }),
}
const animalProducer: Producer<Animal> = dogProducer

const animalConsumer: Consumer<Animal> = {
  accept: animal => console.log(animal.species),
}
const dogConsumer: Consumer<Dog> = animalConsumer

console.log(animalProducer.read().species)
dogConsumer.accept({ species: 'dog', bark: () => 'woof' })
