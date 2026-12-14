using System;

static double CircleArea(double radius)
{
    const double π = 3.14159;
    double δ = radius * radius;
    return π * δ;
}

Console.WriteLine(CircleArea(2));
Console.WriteLine(CircleArea(1));
