import std.stdio : writefln;

double circleArea(double radius) {
    enum double π = 3.14159;
    double δ = radius * radius;
    return π * δ;
}

void main() {
    writefln("%.5f %.5f", circleArea(2.0), circleArea(1.0));
}
