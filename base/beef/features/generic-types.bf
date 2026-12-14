using System;

namespace Demo;

class Program
{
    static T FirstOrDefault<T>(Span<T> items, T fallback)
    {
        return (items.Length > 0) ? items[0] : fallback;
    }

    public static void Main()
    {
        int[2] nums = .(10, 20);
        Span<StringView> empty = .();

        Console.WriteLine(FirstOrDefault<int>(nums, 0));           // 10
        Console.WriteLine(FirstOrDefault<StringView>(empty, "none")); // none
    }
}
