using System;

static int Halvings(int value)
{
    int steps = 0;
    while (value > 1)
    {
        value /= 2;
        steps++;
    }
    return steps;
}

Console.WriteLine(Halvings(16));
Console.WriteLine(Halvings(1));
