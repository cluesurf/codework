using System;

namespace Demo;

class Program
{
    static StringView ClassifyScore(int score)
    {
        switch (score)
        {
        case 100:
            return "perfect";
        case let s when s >= 80 && s <= 99:
            return "strong";
        case let s when s >= 60 && s <= 79:
            return "passing";
        default:
            return "retry";
        }
    }

    public static void Main()
    {
        Console.WriteLine(ClassifyScore(100)); // perfect
        Console.WriteLine(ClassifyScore(88));  // strong
        Console.WriteLine(ClassifyScore(65));  // passing
        Console.WriteLine(ClassifyScore(42));  // retry
    }
}
