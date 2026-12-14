using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        StringView address = """
Line 1
Line 2
""";

        int lineCount = 0;
        for (let line in address.Split('\n'))
        {
            if (line.Length > 0)
                lineCount++;
        }

        Console.WriteLine(address);
        Console.WriteLine(lineCount); // 2
    }
}
