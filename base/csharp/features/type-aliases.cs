using System;
using Point2D = (double X, double Y);

static double Manhattan(Point2D point) => Math.Abs(point.X) + Math.Abs(point.Y);

Console.WriteLine(Manhattan((3.0, 4.0)));
