using System;

Console.WriteLine(Describer.Describe(42));
Console.WriteLine(Describer.Describe("hi"));
Console.WriteLine(Describer.Describe(3, 4));

static class Describer
{
    public static string Describe(int value) => $"int: {value}";
    public static string Describe(string value) => $"text: {value}";
    public static string Describe(int first, int second) => $"pair: {first + second}";
}
