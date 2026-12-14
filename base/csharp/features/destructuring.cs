using System;

var (x, y) = new Point(3, 4);
var (name, score) = ("Ada", 42);
Console.WriteLine($"{name}: ({x}, {y}) -> {score}");

readonly record struct Point(int X, int Y);
