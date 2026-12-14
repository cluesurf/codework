using System;

var first = new Node(1);
var second = new Node(1);
var same = first;

Console.WriteLine($"equal(first, second)={first == second}");
Console.WriteLine($"sameIdentity(first, same)={ReferenceEquals(first, same)}");
Console.WriteLine($"sameIdentity(first, second)={ReferenceEquals(first, second)}");

sealed record Node(int Value);
