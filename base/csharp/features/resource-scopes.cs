using System;
using System.Collections.Generic;

var log = new List<string>();
try
{
    using (new MockLock(log))
    {
        log.Add("work");
        throw new InvalidOperationException("abort");
    }
}
catch (InvalidOperationException) { }

Console.WriteLine(string.Join(", ", log));

sealed class MockLock : IDisposable
{
    private readonly List<string> _log;
    public MockLock(List<string> log) { _log = log; _log.Add("acquired"); }
    public void Dispose() => _log.Add("released");
}
