using System;

namespace Demo;

class MathChecks
{
    public static int Add(int a, int b)
    {
        return a + b;
    }

    [Test]
    public static void AddsIntegers()
    {
        Test.Assert(Add(2, 3) == 5);
    }
}
