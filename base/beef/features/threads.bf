using System;
using System.Threading;

namespace Demo;

class SumTask
{
    public Span<int> Values;
    public int Result;

    public this(Span<int> values)
    {
        Values = values;
    }

    public void Run()
    {
        int sum = 0;
        for (let value in Values)
            sum += value;
        Result = sum;
    }
}

class Program
{
    public static void Main()
    {
        int[3] leftNums = .(1, 2, 3);
        int[3] rightNums = .(4, 5, 6);
        let leftTask = scope SumTask(leftNums);
        let rightTask = scope SumTask(rightNums);

        let leftThread = scope Thread(scope => leftTask.Run);
        let rightThread = scope Thread(scope => rightTask.Run);
        leftThread.Start(false);
        rightThread.Start(false);

        leftThread.Join();
        rightThread.Join();
        Console.WriteLine(leftTask.Result + rightTask.Result); // 21
    }
}
