using System;
using System.Runtime.InteropServices;

Console.WriteLine(NativeMath.Abs(-42));
Console.WriteLine(NativeMath.Abs(17));

static class NativeMath
{
    [DllImport("c", EntryPoint = "abs")]
    public static extern int Abs(int value);
}
