using System;

static int ReadAt(int[] numbers, int index) => numbers[index];

int[] numbers = [10, 20, 30];
Console.WriteLine(ReadAt(numbers, 2));
try
{
    Console.WriteLine(ReadAt(numbers, 5));
}
catch (IndexOutOfRangeException)
{
    Console.WriteLine("index out of range");
}
