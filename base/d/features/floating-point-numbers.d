import std.math : isInfinity, isNaN;
import std.stdio : writefln, writeln;

double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

void main() {
    double zero = 0.0;
    double positiveInf = 1.0 / zero;
    double notANumber = zero / zero;
    writefln("%.15f", circleArea(2.5));
    writeln(isInfinity(positiveInf), " ", isNaN(notANumber), " ", notANumber != notANumber);
}
