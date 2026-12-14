using System;

static int CountDigits(int value)
{
    int digits = 0;
    do
    {
        digits++;
        value /= 10;
    }
    while (value > 0);
    return digits;
}

Console.WriteLine(CountDigits(0));
Console.WriteLine(CountDigits(4096));
