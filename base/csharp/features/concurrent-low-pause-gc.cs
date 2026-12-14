using System;
using System.Runtime;
using System.Threading;

long workerTicks = 0;
int running = 1;
var worker = new Thread(() =>
{
    while (Volatile.Read(ref running) == 1)
    {
        Interlocked.Increment(ref workerTicks);
    }
});

worker.Start();
long checksum = 0;
for (int index = 0; index < 100_000; index++)
{
    var session = new Session(index, new byte[64]);
    checksum += session.Id;
}
Volatile.Write(ref running, 0);
worker.Join();

Console.WriteLine($"mode={GCSettings.LatencyMode}, ticks={workerTicks}, checksum={checksum}");

sealed record Session(int Id, byte[] Buffer);
