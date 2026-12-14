using System;
using System.Collections.Generic;
using System.Threading.Tasks;

static async IAsyncEnumerable<int> CountUpAsync(int limit)
{
    for (int value = 1; value <= limit; value++)
    {
        await Task.Yield();
        yield return value;
    }
}

int total = 0;
await foreach (int item in CountUpAsync(3))
{
    total += item;
}
Console.WriteLine(total);
