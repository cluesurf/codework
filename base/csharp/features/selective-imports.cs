namespace Stats
{
    public static class Bounds
    {
        public static int Min(int first, int second) => first < second ? first : second;
        public static int Max(int first, int second) => first > second ? first : second;
    }

    public static class Signs { public static int Abs(int value) => value < 0 ? -value : value; }
}

namespace Demo
{
    using System;
    using static Stats.Bounds;

    static class Program
    {
        static void Main()
        {
            Console.WriteLine(Min(3, 7));
            Console.WriteLine(Max(3, 7));
            // Abs(-3); // CS0103: 'Abs' is not imported into scope
        }
    }
}
