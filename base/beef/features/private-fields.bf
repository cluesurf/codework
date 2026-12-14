using System;

namespace Demo;

class SecretCounter
{
    private int mCount = 0;

    public int Next()
    {
        mCount++;
        return mCount;
    }
}

class Program
{
    public static void Main()
    {
        let counter = scope SecretCounter();
        Console.WriteLine(counter.Next()); // 1
        Console.WriteLine(counter.Next()); // 2
        // Console.WriteLine(counter.mCount); // compile error: private field
    }
}
