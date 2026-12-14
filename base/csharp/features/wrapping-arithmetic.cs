using System;

static byte WrappingAdd(byte left, byte right) => unchecked((byte)(left + right));
static byte WrappingSub(byte left, byte right) => unchecked((byte)(left - right));

Console.WriteLine(WrappingAdd(250, 10));
Console.WriteLine(WrappingSub(2, 5));
