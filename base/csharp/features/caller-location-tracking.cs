using System;
using System.Runtime.CompilerServices;

static string AssertPositive(
    int value,
    [CallerFilePath] string file = "",
    [CallerLineNumber] int line = 0)
{
    if (value <= 0)
    {
        throw new ArgumentOutOfRangeException(nameof(value), $"{file}:{line}: expected positive");
    }
    return $"{file}:{line}";
}

Console.WriteLine(AssertPositive(5));
