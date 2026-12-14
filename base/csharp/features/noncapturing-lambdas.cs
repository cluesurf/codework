using System;

int bonus = 5;
Func<int, int> doubleValue = static value => value * 2;
Console.WriteLine(doubleValue(7));
// Compile-time error CS8820: static value => value + bonus
Console.WriteLine(bonus);
