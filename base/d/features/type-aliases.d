import std.stdio : writeln;
import std.typecons : Tuple, tuple;

alias Point2D = Tuple!(double, double);

double manhattan(Point2D point) {
    return point[0] + point[1];
}

void main() {
    writeln(manhattan(tuple(3.0, 4.0)));
}
