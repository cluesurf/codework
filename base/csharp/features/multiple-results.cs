using System;

static (int Quotient, int Remainder) DivMod(int dividend, int divisor) =>
    (dividend / divisor, dividend % divisor);

var (quotient, remainder) = DivMod(17, 5);
Console.WriteLine($"({quotient}, {remainder})");
