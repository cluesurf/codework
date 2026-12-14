using System;
using System.Collections.Generic;

Dictionary<string, int> scores = new()
{
    ["ada"] = 95,
    ["lin"] = 88,
    ["sam"] = 91,
};
scores["lin"] = 92;

Console.WriteLine(scores["lin"]);
Console.WriteLine(scores["ada"]);
