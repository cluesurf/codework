using System;

static int Summarize()
{
    var count = 42;
    var scores = new[] { 1.5, 2.5 };
    return count + scores.Length;
}

Console.WriteLine(Summarize());
