using System;

namespace Demo;

interface IGreeter
{
    void Greet(StringView name, String outText);
}

class FriendlyGreeter : IGreeter
{
    public void Greet(StringView name, String outText)
    {
        outText.AppendF("Hello, {}!", name);
    }
}

class Program
{
    public static void Main()
    {
        IGreeter greeter = scope FriendlyGreeter();
        let message = scope String();
        greeter.Greet("Ada", message);
        Console.WriteLine(message); // Hello, Ada!
    }
}
