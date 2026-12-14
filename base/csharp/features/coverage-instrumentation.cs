// Collect line and branch coverage via the built-in test runner and Coverlet:
// dotnet test --collect:"XPlat Code Coverage"
using System;

static string Classify(int value)
{
    if (value >= 0)
    {
        return "non-negative";
    }
    return "negative";
}

// Testing only the positive branch records 1 hit on positive, 0 hits on negative.
Console.WriteLine(Classify(5));
