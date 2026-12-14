#nullable enable
using System;

static string? FindCity(string code) => code == "BKY" ? "Berkeley" : null;

static string CityOrUnknown(string code) => FindCity(code) ?? "unknown";

Console.WriteLine(CityOrUnknown("BKY"));
Console.WriteLine(CityOrUnknown("ZZZ"));
