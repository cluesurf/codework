using System;

namespace Demo;

enum Status
{
    Pending,
    Ready,
    Failed
}

class Program
{
    static StringView Describe(Status status)
    {
        switch (status)
        {
        case .Pending: return "pending";
        case .Ready:   return "ready";
        case .Failed:  return "failed";
        }
    }

    public static void Main()
    {
        Console.WriteLine(Describe(.Ready)); // ready
    }
}
