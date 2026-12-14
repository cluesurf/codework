using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int[4] values = .(10, 20, 30, 40);
        int* ptr = &values[0];

        int third = *(ptr + 2);
        int distance = (int)((ptr + 3) - ptr);

        Console.WriteLine("third={} distance={}", third, distance); // third=30 distance=3
    }
}
