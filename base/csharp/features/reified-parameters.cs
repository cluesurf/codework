using System;
using System.Collections.Generic;

static List<T> FilterByType<T>(IEnumerable<object> items)
{
    var matches = new List<T>();
    foreach (object item in items)
    {
        if (item is T typed) matches.Add(typed);
    }
    return matches;
}

object[] mixed = [1, "red", 2, "blue"];
Console.WriteLine(string.Join(", ", FilterByType<string>(mixed)));
Console.WriteLine(string.Join(", ", FilterByType<int>(mixed)));
