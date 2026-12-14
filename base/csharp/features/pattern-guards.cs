using System;

static string ComparePair(int first, int second) => (first, second) switch
{
    var (left, right) when left == right => "equal",
    var (left, right) when left > right => "greater",
    _ => "less",
};

Console.WriteLine(ComparePair(3, 3));
Console.WriteLine(ComparePair(5, 2));
Console.WriteLine(ComparePair(1, 4));
