using System;

static int Measure(object value)
{
    if (value is string text)
    {
        return text.Length;
    }
    if (value is int number)
    {
        return number;
    }
    throw new ArgumentException("Expected string or int", nameof(value));
}

Console.WriteLine(Measure("ada"));
Console.WriteLine(Measure(42));
