import std.math : sqrt;
import std.stdio : writeln;

double hypotenuse(double width, double height) {
    double square(double value) {
        return value * value;
    }
    return sqrt(square(width) + square(height));
}

void main() {
    writeln(hypotenuse(3.0, 4.0), " ", hypotenuse(5.0, 12.0));
}
