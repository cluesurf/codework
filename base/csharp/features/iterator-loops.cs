using System;
using System.Collections.Generic;

static int TotalChars(IEnumerable<string> words)
{
    int total = 0;
    foreach (string word in words)
    {
        total += word.Length;
    }
    return total;
}

Console.WriteLine(TotalChars(["ant", "bear", "cat"]));
Console.WriteLine(TotalChars([]));
