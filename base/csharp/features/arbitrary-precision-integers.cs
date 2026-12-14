using System;
using System.Numerics;

static BigInteger Factorial(int limit)
{
    BigInteger product = BigInteger.One;
    for (int value = 2; value <= limit; value++)
    {
        product *= value;
    }
    return product;
}

Console.WriteLine(BigInteger.Pow(2, 100));
Console.WriteLine(Factorial(30));
