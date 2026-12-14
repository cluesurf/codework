using System;

namespace Demo;

class Program
{
    static int TotalChars(Span<StringView> words)
    {
        int total = 0;
        for (let word in words)
            total += word.Length;
        return total;
    }

    public static void Main()
    {
        StringView[3] words = .("ant", "bear", "cat");
        Console.WriteLine(TotalChars(words)); // 10
    }
}
