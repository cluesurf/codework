using System;

string snippet = """
    {
      "path": "C:\\bin\\app"
    }
    """;

Console.WriteLine(snippet.Contains(@"C:\\bin\\app"));
Console.WriteLine(snippet.Contains("\"path\""));
