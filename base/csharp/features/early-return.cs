using System;

static int FirstEven(int[] numbers)
{
    foreach (int number in numbers)
    {
        if (number % 2 == 0)
        {
            return number;
        }
    }
    return -1;
}

Console.WriteLine(FirstEven([1, 3, 8, 10]));
Console.WriteLine(FirstEven([1, 3, 5]));
