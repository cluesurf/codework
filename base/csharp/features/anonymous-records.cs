using System;

static string FormatSummary(dynamic entry) => $"{entry.Name}: {entry.Score}";

var entry = new { Name = "Ada", Score = 95 };
Console.WriteLine(FormatSummary(entry));
