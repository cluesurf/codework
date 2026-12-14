using System;

namespace Demo;

class Program
{
    static int FirstEven(Span<int> nums)
    {
        for (let value in nums)
        {
            if (value % 2 == 0)
                return value;
        }
        return -1;
    }

    public static void Main()
    {
        int[4] withEven = .(1, 3, 8, 10);
        int[3] allOdd = .(1, 3, 5);
        Console.WriteLine(FirstEven(withEven)); // 8
        Console.WriteLine(FirstEven(allOdd));   // -1
    }
}
