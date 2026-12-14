using System;

namespace Demo;

struct FixedVec<T, N> where N : const int
{
    public T[N] Data;
    public int Length => N;

    public this(T[N] data)
    {
        Data = data;
    }

    public T Head()
    {
        Compiler.Assert(N > 0, "FixedVec length must be greater than zero");
        return Data[0];
    }
}

class Program
{
    public static void Main()
    {
        let vec = FixedVec<int, 3>(.(1, 2, 3));
        Console.WriteLine("len={} head={}", vec.Length, vec.Head()); // len=3 head=1
    }
}
