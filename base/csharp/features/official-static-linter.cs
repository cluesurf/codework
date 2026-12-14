// Built-in Roslyn analyzers flag unused locals (CS0219/IDE0059) and redundant bools (IDE0075):
// dotnet build -p:AnalysisLevel=latest-recommended && dotnet format analyzers
using System;

static bool IsEnabled(bool flag) => flag;

Console.WriteLine(IsEnabled(true));
Console.WriteLine(IsEnabled(false));
