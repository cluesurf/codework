using System;

static int EndsSum(int[] items) => items switch
{
    [var first, .., var last] => first + last,
    [var only] => only,
    [] => 0,
};

Console.WriteLine(EndsSum([10, 20, 30, 5]));
Console.WriteLine(EndsSum([9]));
Console.WriteLine(EndsSum([]));
