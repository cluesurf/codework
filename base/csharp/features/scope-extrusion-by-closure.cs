using System;

static Func<int, int> MakeAdder(int offset)
{
    int captured = offset;
    return value => value + captured;
}

Func<int, int> addSeven = MakeAdder(7);
Func<int, int> addTen = MakeAdder(10);

Console.WriteLine(addSeven(5));
Console.WriteLine(addTen(5));
