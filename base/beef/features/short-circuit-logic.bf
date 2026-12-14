using System;

namespace Demo;

class Program
{
    static int sProbeCount = 0;

    static bool SafeDivides(int divisor, int dividend)
    {
        return divisor != 0 && (dividend % divisor == 0);
    }

    static bool ProbeSideEffect()
    {
        sProbeCount++;
        return true;
    }

    public static void Main()
    {
        bool divides = SafeDivides(0, 10);
        bool skipped = true || ProbeSideEffect();
        Console.WriteLine("{} {} {}", divides, skipped, sProbeCount); // False True 0
    }
}
