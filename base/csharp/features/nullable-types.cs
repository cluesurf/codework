#nullable enable
using System;

static string? FindNick(int id) => id == 1 ? "ada" : null;

static int NickLength(int id) => FindNick(id) is string nick ? nick.Length : 0;

Console.WriteLine(NickLength(1));
Console.WriteLine(NickLength(9));
