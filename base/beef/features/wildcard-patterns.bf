using System;

namespace Demo;

class Program
{
    static T Middle<T>((T, T, T) triple)
    {
        switch (triple)
        {
        case (?, let y, ?):
            return y;
        }
    }

    public static void Main()
    {
        Console.WriteLine(Middle((1, 42, 9)));      // 42
        Console.WriteLine(Middle(("a", "b", "c"))); // b
    }
}
