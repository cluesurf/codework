using System;

namespace Demo;

class Program
{
    static int RunScore()
    {
        int score = 10;
        score = score + 15;
        score = 40;
        return score;
    }

    public static void Main()
    {
        Console.WriteLine(RunScore()); // 40
    }
}
