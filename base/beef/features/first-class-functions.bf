using System;

namespace Demo;

class Program
{
    static int AddOne(int x) => x + 1;
    static int Square(int x) => x * x;

    static int ApplyAll(Span<function int(int)> operations, int start)
    {
        int current = start;
        for (let op in operations)
            current = op(current);
        return current;
    }

    public static void Main()
    {
        function int(int)[2] pipeline = .( => AddOne, => Square );
        Console.WriteLine(ApplyAll(pipeline, 3)); // 16
    }
}
