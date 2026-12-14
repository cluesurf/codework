using System;

namespace Demo;

class Program
{
    static void Describe(int value, String outText) => outText.AppendF("int: {}", value);
    static void Describe(StringView value, String outText) => outText.AppendF("text: {}", value);
    static void Describe(int first, int second, String outText) => outText.AppendF("pair: {}", first + second);

    public static void Main()
    {
        let a = scope String();
        let b = scope String();
        let c = scope String();

        Describe(42, a);
        Describe("hi", b);
        Describe(3, 4, c);

        Console.WriteLine("{} | {} | {}", a, b, c);
    }
}
