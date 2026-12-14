using System;
using System.Collections.Generic;
using System.Runtime.CompilerServices;

List<string> cleanupLog = [];

[MethodImpl(MethodImplOptions.NoInlining)]
static void AllocateTemporary(List<string> log)
{
    _ = new ResourceHandle(log);
}

AllocateTemporary(cleanupLog);
GC.Collect();
GC.WaitForPendingFinalizers();

Console.WriteLine(string.Join(", ", cleanupLog));

sealed class ResourceHandle(List<string> cleanupLog)
{
    ~ResourceHandle()
    {
        cleanupLog.Add("released");
    }
}
