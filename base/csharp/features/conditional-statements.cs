using System;
using System.Collections.Generic;

static void RecordSign(int value, List<string> log)
{
    if (value > 0)
    {
        log.Add("pos");
    }
    else if (value == 0)
    {
        log.Add("zero");
    }
    else
    {
        log.Add("neg");
    }
}

List<string> log = [];
foreach (int sample in new[] { 4, 0, -9 })
{
    RecordSign(sample, log);
}
Console.WriteLine(string.Join(", ", log));
