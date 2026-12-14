using System;

namespace Csv
{
    static class Formatter { public static string Format(string[] items) => string.Join(",", items); }
}

namespace Tsv
{
    static class Formatter { public static string Format(string[] items) => string.Join("\t", items); }
}

namespace Demo
{
    static class Program
    {
        static void Main()
        {
            string[] row = ["a", "b"];
            Console.WriteLine(Csv.Formatter.Format(row));
            Console.WriteLine(Tsv.Formatter.Format(row));
        }
    }
}
