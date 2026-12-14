using System;
using System.Collections.Generic;

static void RunWithCleanup(bool shouldFail, List<string> log)
{
    try
    {
        log.Add("open");
        if (shouldFail)
        {
            throw new InvalidOperationException("failed");
        }
    }
    finally
    {
        log.Add("closed");
    }
}

List<string> okLog = [];
RunWithCleanup(false, okLog);
List<string> failLog = [];
try { RunWithCleanup(true, failLog); } catch (InvalidOperationException) { }
Console.WriteLine($"ok=[{string.Join(", ", okLog)}], fail=[{string.Join(", ", failLog)}]");
