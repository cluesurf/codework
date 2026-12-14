using System;
using System.Linq;
using System.Threading.Tasks;

static async Task<int> SumSquaresParallelAsync(int count)
{
    Task<int>[] tasks = Enumerable.Range(1, count)
        .Select(value => Task.Run(() => value * value))
        .ToArray();
    int[] results = await Task.WhenAll(tasks);
    return results.Sum();
}

Console.WriteLine(await SumSquaresParallelAsync(16));
Console.WriteLine(await SumSquaresParallelAsync(4));
