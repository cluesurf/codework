using System;
using System.Globalization;

static string FormatRow(string label, double value) =>
    FormattableString.Invariant($"{label,-6}={value:F2}");

Console.WriteLine(FormatRow("pi", 3.14159));
Console.WriteLine(FormatRow("e", 2.71828));
