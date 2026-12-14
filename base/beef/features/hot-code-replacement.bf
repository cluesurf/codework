using System;

namespace Demo;

class Worker
{
    public int Count = 5;

    // With Beef hot-compile enabled (BF_ALLOW_HOT_SWAPPING), editing Step()
    // from `Count += 1` to `Count += 10` patches the live method in place
    // while keeping this Worker instance and its existing Count == 5 intact.
    public int Step()
    {
#if WORKER_V1
        Count += 1;
#else
        Count += 10;
#endif
        return Count;
    }
}

class Program
{
    public static void Main()
    {
        let worker = scope Worker();
        Console.WriteLine(worker.Step()); // 15 after live swap from v1 to v2
    }
}
