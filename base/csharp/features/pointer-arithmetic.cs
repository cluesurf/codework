using System;

int[] values = [10, 20, 30, 40];
unsafe
{
    fixed (int* pointer = values)
    {
        int third = *(pointer + 2);
        long distance = (pointer + 3) - pointer;
        Console.WriteLine($"{third}, {distance}");
    }
}
