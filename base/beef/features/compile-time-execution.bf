using System;

namespace Demo;

class Program
{
    [Comptime(ConstEval=true)]
    static int Factorial(int n)
    {
        int result = 1;
        for (int i = 2; i <= n; i++)
            result *= i;
        return result;
    }

    const int Fact6 = Factorial(6);

    public static void Main()
    {
        Console.WriteLine(Fact6); // 720
    }
}
