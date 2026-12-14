using System;

namespace Demo;

class Program
{
    static delegate int(int) MakeAdder(int step)
    {
        return new (int x) => x + step;
    }

    public static void Main()
    {
        let addFive = MakeAdder(5);
        defer delete addFive;
        let addTen = MakeAdder(10);
        defer delete addTen;

        Console.WriteLine(addFive(7)); // 12
        Console.WriteLine(addTen(3));  // 13
    }
}
