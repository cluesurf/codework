using System;

namespace Demo;

struct PointStruct
{
    public int X;
    public this(int x) { X = x; }
}

class PointClass
{
    public int X;
    public this(int x) { X = x; }
}

class Program
{
    public static void Main()
    {
        var originalStruct = PointStruct(1);
        var copyStruct = originalStruct;
        copyStruct.X = 99;

        let originalClass = scope PointClass(1);
        let copyClass = originalClass;
        copyClass.X = 99;

        Console.WriteLine("struct: orig={} copy={}", originalStruct.X, copyStruct.X); // 1, 99
        Console.WriteLine("class: orig={} copy={}", originalClass.X, copyClass.X);    // 99, 99
    }
}
