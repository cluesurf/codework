using System;

static void BumpSlot(int[] counts, Func<int> getIndex)
{
    counts[getIndex()] += 5;
}

int[] counts = [10, 20];
int callCounter = 0;
BumpSlot(counts, () =>
{
    callCounter++;
    return 1;
});

Console.WriteLine($"[{string.Join(", ", counts)}], calls={callCounter}");
