using System;

static string Greet(string name, string punctuation = "!") =>
    $"Hello, {name}{punctuation}";

Console.WriteLine(Greet("Ada"));
Console.WriteLine(Greet("Ada", "?"));
