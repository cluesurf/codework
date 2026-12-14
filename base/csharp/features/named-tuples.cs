using System;

(int X, int Y) point = (X: 3, Y: 4);
int sum = point.X + point.Item2;
Console.WriteLine($"x={point.X}, y={point.Item2}, sum={sum}");
