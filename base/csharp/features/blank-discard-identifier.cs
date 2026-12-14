using System;

static TSecond SecondValue<TFirst, TSecond>((TFirst, TSecond) pair)
{
    (_, var second) = pair;
    return second;
}

Console.WriteLine(SecondValue((10, 42)));
Console.WriteLine(SecondValue(("skip", "keep")));
