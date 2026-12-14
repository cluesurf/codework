// Format source files deterministically using the official .NET formatter:
// dotnet format whitespace
using System;

static string Greet(string name)
{
    return $"Hello, {name}!";
}

Console.WriteLine(Greet("Ada"));
