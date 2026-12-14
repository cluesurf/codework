using System;

namespace Demo;

class Program
{
    static int ReadAt(Span<int> nums, int index)
    {
        return nums[index]; // bounds-checked at runtime in Beef
    }

    public static void Main()
    {
        int[3] nums = .(10, 20, 30);
        Console.WriteLine(ReadAt(nums, 2)); // 30
        // ReadAt(nums, 5); // runtime bounds check failure
    }
}
