#nullable enable
using System;

static string CityOf(User? user) => user?.Profile?.City ?? "unknown";

Console.WriteLine(CityOf(new User(new Profile("Berkeley"))));
Console.WriteLine(CityOf(new User(null)));

sealed record Profile(string? City);
sealed record User(Profile? Profile);
