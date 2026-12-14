using System;

static unsafe int ReadUnchecked(int[] items, int index)
{
    fixed (int* pointer = items)
    {
        return *(pointer + index);
    }
}

int[] items = [10, 20, 30];
Console.WriteLine(ReadUnchecked(items, 2));
