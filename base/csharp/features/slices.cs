using System;

int[] items = [10, 20, 30, 40, 50];
ReadOnlySpan<int> middle = items.AsSpan()[1..4];

int total = 0;
foreach (int value in middle)
{
    total += value;
}
Console.WriteLine(total);
