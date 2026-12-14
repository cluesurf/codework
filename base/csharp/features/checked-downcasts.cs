using System;

static int StringLengthOrMinusOne(object value) =>
    value is string text ? text.Length : -1;

Console.WriteLine(StringLengthOrMinusOne("hello"));
Console.WriteLine(StringLengthOrMinusOne(42));
