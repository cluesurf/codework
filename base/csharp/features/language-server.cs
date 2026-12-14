// Official Roslyn Language Server (Microsoft.CodeAnalysis.LanguageServer / C# Dev Kit)
// Hover on Greet reports: string Greet(string name)
using System;

static string Greet(string name) => $"Hello, {name}!";

Console.WriteLine(Greet("Ada"));
