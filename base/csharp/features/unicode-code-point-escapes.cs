using System;
using System.Collections.Generic;
using System.Text;

string badge = "\u03BB \U0001F680";
List<string> scalarValues = [];
foreach (Rune rune in badge.EnumerateRunes())
{
    scalarValues.Add($"0x{rune.Value:X4}");
}

Console.WriteLine(badge);
Console.WriteLine(string.Join(", ", scalarValues));
