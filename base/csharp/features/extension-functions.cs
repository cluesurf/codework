using System;

Console.WriteLine(string.Join(", ", "alpha beta gamma".Words()));

static class StringExtensions
{
    public static string[] Words(this string text) =>
        text.Split(' ', StringSplitOptions.RemoveEmptyEntries);
}
