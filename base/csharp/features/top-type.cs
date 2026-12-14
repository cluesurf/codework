using System;

static string DescribeAny(object value) => value switch
{
    int number => number.ToString(),
    string text => text,
    bool flag => flag ? "true" : "false",
    _ => value.ToString() ?? string.Empty,
};

Console.WriteLine(DescribeAny(42));
Console.WriteLine(DescribeAny("ok"));
Console.WriteLine(DescribeAny(true));
