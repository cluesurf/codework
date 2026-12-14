using System;

namespace Demo;

class Program
{
    static int CodePoint(char32 ch)
    {
        return (int)ch;
    }

    public static void Main()
    {
        char8 letter = 'A';
        char32 omega = 'Ω';

        Console.WriteLine(CodePoint(letter)); // 65
        Console.WriteLine(CodePoint(omega));  // 937
    }
}
