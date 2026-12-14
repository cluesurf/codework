using System;

IProducer<Dog> dogProducer = new DogProducer();
IProducer<Animal> animalProducer = dogProducer;
Console.WriteLine(animalProducer.Read().Species);

IConsumer<Animal> animalConsumer = new AnimalConsumer();
IConsumer<Dog> dogConsumer = animalConsumer;
dogConsumer.Accept(new Dog());

record Animal(string Species);
record Dog() : Animal("dog");
interface IProducer<out T> { T Read(); }
interface IConsumer<in T> { void Accept(T value); }
sealed class DogProducer : IProducer<Dog> { public Dog Read() => new(); }
sealed class AnimalConsumer : IConsumer<Animal> { public void Accept(Animal a) => Console.WriteLine(a.Species); }
