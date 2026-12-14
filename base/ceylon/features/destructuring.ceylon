class Point(shared Integer x, shared Integer y) {
    shared [Integer, Integer] coordinates => [x, y];
}

shared void run() {
    value point = Point(3, 4);
    value [x, y] = point.coordinates;
    value [name, score] = ["Ada", 42];
    print("x=``x``, y=``y``");
    print("name=``name``, score=``score``");
}
