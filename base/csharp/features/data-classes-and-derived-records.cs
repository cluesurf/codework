using System;

var first = new Point(3, 4);
var second = new Point(3, 4);
var moved = first with { Y = 9 };

Console.WriteLine(first == second);
Console.WriteLine(moved);

record Point(int X, int Y);
