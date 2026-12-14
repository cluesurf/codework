using System;
using System.Threading.Tasks;

static Task<string> ResolveNameAsync(string name) => Task.FromResult(name);

static async Task<string> FetchGreetingAsync(string name)
{
    string resolved = await ResolveNameAsync(name);
    return $"Hello, {resolved}!";
}

Console.WriteLine(await FetchGreetingAsync("Ada"));
