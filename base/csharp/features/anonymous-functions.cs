using System;

static Func<int, int> MakeAdder(int step) => value => value + step;

var addFive = MakeAdder(5);
Console.WriteLine(addFive(7));
