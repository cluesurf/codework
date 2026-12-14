using System;

static int DescribeAny(object value) => value switch
{
    int n => n * 2,
    string text => text.Length,
    _ => 0,
};

Console.WriteLine(DescribeAny(21));
Console.WriteLine(DescribeAny("hello"));
Console.WriteLine(DescribeAny(true));
