using System;

namespace Demo;

class Program
{
    static StringView Classify(int temperature)
    {
        let tier = (temperature >= 30) ? "hot" : (temperature >= 15) ? "mild" : "cold";
        return tier;
    }

    public static void Main()
    {
        Console.WriteLine(Classify(32)); // hot
        Console.WriteLine(Classify(20)); // mild
        Console.WriteLine(Classify(5));  // cold
    }
}
