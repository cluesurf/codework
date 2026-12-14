using System;

IGreeter greeter = new FriendlyGreeter();
Console.WriteLine(greeter.Greet("Ada"));

interface IGreeter
{
    string Greet(string name);
}

sealed class FriendlyGreeter : IGreeter
{
    public string Greet(string name) => $"Hello, {name}!";
}
