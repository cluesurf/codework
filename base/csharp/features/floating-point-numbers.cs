using System;

static double CircleArea(double radius) => 3.141592653589793 * radius * radius;

double positiveInfinity = 1.0 / 0.0;
double notANumber = 0.0 / 0.0;

Console.WriteLine(CircleArea(2.5));
Console.WriteLine(positiveInfinity);
Console.WriteLine(double.IsNaN(notANumber));
