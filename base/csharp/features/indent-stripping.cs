using System;

string poem = """
    first
      second
    """;

string[] lines = poem.ReplaceLineEndings("\n").Split('\n');
Console.WriteLine(string.Join(" | ", lines));
Console.WriteLine(poem.StartsWith("first"));
