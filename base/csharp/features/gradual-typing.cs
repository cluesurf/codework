using System;
using Microsoft.CSharp.RuntimeBinder;

static dynamic LoadRaw(bool valid) => valid ? 21 : "bad";
static int DoubleCount(int value) => value * 2;

Console.WriteLine(DoubleCount(LoadRaw(true)));
try
{
    Console.WriteLine(DoubleCount(LoadRaw(false)));
}
catch (RuntimeBinderException)
{
    Console.WriteLine("runtime contract error");
}
