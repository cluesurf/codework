using System;

static int ApplyTwice(Func<int, int> fn, int value) => fn(fn(value));

int result = ApplyTwice(x => x + 3, 4);
Console.WriteLine(result);
