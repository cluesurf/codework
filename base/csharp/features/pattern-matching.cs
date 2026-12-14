using System;

static string ClassifyScore(int score) => score switch
{
    100 => "perfect",
    >= 80 and <= 99 => "strong",
    >= 60 and <= 79 => "passing",
    _ => "retry",
};

foreach (int score in new[] { 100, 88, 65, 42 })
{
    Console.WriteLine($"{score} -> {ClassifyScore(score)}");
}
