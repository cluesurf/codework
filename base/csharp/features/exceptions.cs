using System;

static int ParsePositive(string text)
{
    int value = int.Parse(text);
    if (value <= 0)
    {
        throw new ArgumentOutOfRangeException(nameof(text), "must be positive");
    }
    return value;
}

static int SafePositive(string text)
{
    try { return ParsePositive(text); }
    catch (Exception) { return 0; }
}

Console.WriteLine(SafePositive("12"));
Console.WriteLine(SafePositive("-4"));
