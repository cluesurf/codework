using System;

// C# allows trailing commas in collection initializers, enums, and switch arms
// (parameter and argument lists do not take trailing commas).
string[] colors =
[
    "red",
    "green",
    "blue",
];

static string JoinTwo(string first, string second) => $"{first}-{second}";

Console.WriteLine(colors.Length);
Console.WriteLine(JoinTwo(colors[0], colors[2]));
