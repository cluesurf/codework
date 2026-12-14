using System;
using System.Collections;

namespace Demo;

class ScopeGuard
{
    StringView mName;
    List<String> mLog;

    public this(StringView name, List<String> log)
    {
        mName = name;
        mLog = log;
    }

    public ~this()
    {
        mLog.Add(new $"drop:{mName}");
    }
}

class Program
{
    public static void Main()
    {
        let log = scope List<String>();
        defer { for (let entry in log) delete entry; }

        {
            let outer = scope ScopeGuard("outer", log);
            {
                let inner = scope ScopeGuard("inner", log);
            }
        }

        Console.WriteLine("{}, {}", log[0], log[1]); // drop:inner, drop:outer
    }
}
