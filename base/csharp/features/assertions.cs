using System;
using System.Diagnostics;

static int PositiveRatio(int numerator, int denominator)
{
    Debug.Assert(denominator > 0, "denominator must be positive");
    if (denominator <= 0)
    {
        throw new ArgumentOutOfRangeException(nameof(denominator), "denominator must be positive");
    }
    return numerator / denominator;
}

Console.WriteLine(PositiveRatio(10, 2));
