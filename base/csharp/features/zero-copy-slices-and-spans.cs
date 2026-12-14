using System;
using System.Runtime.CompilerServices;

int[] data = [10, 20, 30, 40, 50];
Span<int> middle = data.AsSpan(1, 3);

int total = 0;
foreach (int value in middle) total += value;

bool sameAddress = Unsafe.AreSame(ref middle[0], ref data[1]);
Console.WriteLine($"sum={total}, sameAddress={sameAddress}");
