using System;

static byte CheckedAdd(byte left, byte right) => checked((byte)(left + right));

Console.WriteLine(CheckedAdd(200, 50));
try
{
    Console.WriteLine(CheckedAdd(250, 10));
}
catch (OverflowException)
{
    Console.WriteLine("overflow detected");
}
