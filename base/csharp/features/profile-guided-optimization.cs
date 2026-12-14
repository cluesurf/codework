// Dynamic PGO profiles branch frequencies on .NET to optimize hot paths:
// DOTNET_TieredPGO=1 dotnet run -c Release
using System;

static string Classify(int value) => value > 0 ? "fast" : "slow";

int hits = 0;
for (int i = 0; i < 10_000; i++)
{
    if (Classify(1) == "fast") hits++;
}
Console.WriteLine($"{Classify(1)} ({hits})");
