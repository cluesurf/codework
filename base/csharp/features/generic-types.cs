using System;
using System.Collections.Generic;

static T FirstOrDefault<T>(IReadOnlyList<T> items, T fallback) =>
    items.Count > 0 ? items[0] : fallback;

int firstNumber = FirstOrDefault(new[] { 10, 20 }, 0);
string firstLabel = FirstOrDefault(Array.Empty<string>(), "none");
Console.WriteLine($"{firstNumber} {firstLabel}");
