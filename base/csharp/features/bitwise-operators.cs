using System;

int maskA = 0b1100;
int maskB = 0b1010;

Console.WriteLine(maskA & maskB);
Console.WriteLine(maskA | maskB);
Console.WriteLine(maskA ^ maskB);
Console.WriteLine((~maskA) & 0b1111);
