using System;
using System.Threading.Tasks;

static async Task<int> ContextualDemo(int input)
{
    int async = input * 2;
    await Task.Yield();
    return async;
}

Console.WriteLine(await ContextualDemo(5));
