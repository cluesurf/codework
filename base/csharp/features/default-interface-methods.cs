using System;

IGreeter plain = new PlainGreeter("Mia");
IGreeter formal = new FormalGreeter("Mia");

Console.WriteLine(plain.Welcome());
Console.WriteLine(formal.Welcome());

interface IGreeter
{
    string Name();
    string Welcome() => $"Hello, {Name()}";
}

sealed class PlainGreeter(string name) : IGreeter
{
    public string Name() => name;
}

sealed class FormalGreeter(string name) : IGreeter
{
    public string Name() => name;
    public string Welcome() => $"Greetings, Dr. {Name()}";
}
