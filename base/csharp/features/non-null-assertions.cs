#nullable enable
using System;

static string RequireUpper(string? text) => text!.ToUpperInvariant();

Console.WriteLine(RequireUpper("ada"));
try
{
    Console.WriteLine(RequireUpper(null));
}
catch (NullReferenceException)
{
    Console.WriteLine("null assertion failed");
}
