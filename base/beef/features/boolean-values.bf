using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        bool isReady = true;
        bool hasError = false;

        bool canProceed = isReady && !hasError;
        bool blocked = !isReady || hasError;
        bool isBoolType = (isReady.GetType() == typeof(bool));
        // bool bad = 1; // compile error: int does not implicitly convert to bool

        Console.WriteLine("{} {} {}", canProceed, blocked, isBoolType); // True False True
    }
}
