using System;
using System.Collections;

namespace Demo;

class Program
{
    static void RunWithTrace(List<StringView> trace)
    {
        trace.Add("open");
        defer trace.Add("close");
        trace.Add("work");
    }

    public static void Main()
    {
        let trace = scope List<StringView>();
        RunWithTrace(trace);
        Console.WriteLine("{}, {}, {}", trace[0], trace[1], trace[2]); // open, work, close
    }
}
