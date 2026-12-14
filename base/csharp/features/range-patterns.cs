using System;

static string Grade(int score) => score switch
{
    >= 90 and <= 100 => "A",
    >= 80 and <= 89 => "B",
    >= 0 and <= 79 => "C",
    _ => throw new ArgumentOutOfRangeException(nameof(score)),
};

Console.WriteLine(Grade(95));
Console.WriteLine(Grade(80));
Console.WriteLine(Grade(65));
