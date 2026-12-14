using System;
using System.Threading;
using System.Threading.Tasks;

using var scope = new CancellationTokenSource();
bool slowCancelled = false;

Task slowWorker = Task.Run(async () =>
{
    try { await Task.Delay(5000, scope.Token); }
    catch (OperationCanceledException) { slowCancelled = true; }
});

Task fastFail = Task.Run(() =>
{
    scope.Cancel();
    throw new InvalidOperationException("fast failure");
});

try { await Task.WhenAll(fastFail, slowWorker); }
catch (InvalidOperationException) { }
Console.WriteLine($"slowCancelled={slowCancelled}");
