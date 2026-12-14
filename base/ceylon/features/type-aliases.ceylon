alias Point2D => [Float, Float];

Float manhattan(Point2D p) => p[0].magnitude + p[1].magnitude;

shared void run() {
    [Float, Float] rawPoint = [3.0, 4.0];
    print(manhattan(rawPoint));
}
