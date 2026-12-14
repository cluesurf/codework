using System;

namespace Demo;

class Program
{
    static void Greet(StringView name, String outText, StringView punctuation = "!")
    {
        outText.AppendF("Hello, {}{}", name, punctuation);
    }

    public static void Main()
    {
        let first = scope String();
        Greet("Ada", first);

        let second = scope String();
        Greet("Ada", second, "?");

        Console.WriteLine(first);  // Hello, Ada!
        Console.WriteLine(second); // Hello, Ada?
    }
}
