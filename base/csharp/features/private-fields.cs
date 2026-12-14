using System;

var counter = new SecretCounter();
Console.WriteLine(counter.Next());
Console.WriteLine(counter.Next());
// Console.WriteLine(counter.count); // CS0122: 'SecretCounter.count' is inaccessible

sealed class SecretCounter
{
    private int count = 0;

    public int Next() => ++count;
}
