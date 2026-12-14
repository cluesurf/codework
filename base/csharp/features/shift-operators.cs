using System;

int leftShift = 3 << 2;
int arithmeticRight = -16 >> 2;
int logicalRight = -16 >>> 2;

Console.WriteLine($"{leftShift}, {arithmeticRight}, {logicalRight}");
