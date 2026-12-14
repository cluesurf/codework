using System;
using System.Threading;

using var counter = new ThreadLocal<int>(() => 0);
int resultA = 0;
int resultB = 0;

var threadA = new Thread(() =>
{
    for (int step = 0; step < 3; step++) counter.Value++;
    resultA = counter.Value;
});
var threadB = new Thread(() =>
{
    for (int step = 0; step < 7; step++) counter.Value++;
    resultB = counter.Value;
});

threadA.Start();
threadB.Start();
threadA.Join();
threadB.Join();

Console.WriteLine($"A={resultA}, B={resultB}, main={counter.Value}");
