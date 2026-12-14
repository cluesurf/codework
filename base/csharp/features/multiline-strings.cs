using System;

string address = """
    Line 1
    Line 2
    """;

string[] lines = address.ReplaceLineEndings("\n").Split('\n');
Console.WriteLine(lines.Length);
Console.WriteLine(address);
