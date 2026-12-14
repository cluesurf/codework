using System;

static bool IsWeekend(string day) => day switch
{
    "Sat" or "Sun" => true,
    _ => false,
};

Console.WriteLine(IsWeekend("Sat"));
Console.WriteLine(IsWeekend("Sun"));
Console.WriteLine(IsWeekend("Mon"));
