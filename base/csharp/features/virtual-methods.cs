using System;
using System.Collections.Generic;
using System.Linq;

List<Animal> animals = [new Dog(), new Cat()];
string[] sounds = animals.Select(animal => animal.Sound()).ToArray();
Console.WriteLine(string.Join(", ", sounds));

class Animal
{
    public virtual string Sound() => "silent";
}

sealed class Dog : Animal
{
    public override string Sound() => "woof";
}

sealed class Cat : Animal
{
    public override string Sound() => "meow";
}
