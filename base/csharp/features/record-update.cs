using System;

var original = new Profile("Ada", "member", true);
var promoted = original with { Role = "admin" };

Console.WriteLine(promoted);
Console.WriteLine(original.Role);

sealed record Profile(string Name, string Role, bool Active);
