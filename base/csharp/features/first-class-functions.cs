using System;

static int AddOne(int value) => value + 1;
static int Square(int value) => value * value;

static int ApplyAll(Func<int, int>[] operations, int initial)
{
    int current = initial;
    foreach (Func<int, int> operation in operations)
    {
        current = operation(current);
    }
    return current;
}

Func<int, int>[] pipeline = [AddOne, Square];
Console.WriteLine(ApplyAll(pipeline, 3));
