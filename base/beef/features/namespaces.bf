using System;

namespace Csv
{
    static class Formatter
    {
        public static void Format(Span<StringView> fields, String outText)
        {
            outText.Join(",", fields);
        }
    }
}

namespace Tsv
{
    static class Formatter
    {
        public static void Format(Span<StringView> fields, String outText)
        {
            outText.Join("\t", fields);
        }
    }
}

namespace App
{
    class Program
    {
        public static void Main()
        {
            StringView[2] cols = .("a", "b");
            let csvOut = scope String();
            let tsvOut = scope String();
            Csv.Formatter.Format(cols, csvOut);
            Tsv.Formatter.Format(cols, tsvOut);
            Console.WriteLine("{} | {}", csvOut, tsvOut);
        }
    }
}
