using System;

unsafe
{
    int count = 10;
    int* pointer = &count;
    *pointer = 25;
    Console.WriteLine(count);
}
