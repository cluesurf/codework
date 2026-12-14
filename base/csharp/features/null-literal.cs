#nullable enable
using System;

static string DisplayName(string? nickname) => nickname ?? "guest";

string? nickname = null;
Console.WriteLine(DisplayName(nickname));
Console.WriteLine(DisplayName("Ada"));
