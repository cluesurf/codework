using System;

namespace Demo;

class Program
{
    static int sCallCounter = 0;

    static int GetIndex()
    {
        sCallCounter++;
        return 1;
    }

    static void BumpSlot(Span<int> counts, function int() getIndex)
    {
        counts[getIndex()] += 5;
    }

    public static void Main()
    {
        int[2] counts = .(10, 20);
        BumpSlot(counts, => GetIndex);
        Console.WriteLine("[{}, {}] calls={}", counts[0], counts[1], sCallCounter);
    }
}
