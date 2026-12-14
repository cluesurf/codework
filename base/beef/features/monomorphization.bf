using System;

namespace Demo;

class Program
{
    static T AddPair<T>(T left, T right) where T : operator T + T
    {
        return left + right;
    }

    public static void Main()
    {
        int32 intSum = AddPair<int32>(4, 7);
        double floatSum = AddPair<double>(1.5, 3.0);

        Console.WriteLine("{} ({} bytes)", intSum, sizeof(int32));    // 11 (4 bytes)
        Console.WriteLine("{} ({} bytes)", floatSum, sizeof(double)); // 4.5 (8 bytes)
    }
}
