using System;

int binary = 0b101010;
int hex = 0x2A;
int octal = Convert.ToInt32("52", 8);

Console.WriteLine($"{binary}, {octal}, {hex}");
Console.WriteLine(binary == octal && octal == hex);
