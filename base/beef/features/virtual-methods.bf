using System;
using System.Collections;

namespace Demo;

class Animal
{
    public virtual StringView Sound() => "silent";
}

class Dog : Animal
{
    public override StringView Sound() => "woof";
}

class Cat : Animal
{
    public override StringView Sound() => "meow";
}

class Program
{
    public static void Main()
    {
        let animals = scope List<Animal>() { scope Dog(), scope Cat() };
        for (let animal in animals)
            Console.WriteLine(animal.Sound()); // woof, meow
    }
}
