Float hypotenuse(Float width, Float height) {
    Float square(Float side) => side * side;
    return (square(width) + square(height)) ^ 0.5;
}

shared void run() {
    print(hypotenuse(3.0, 4.0));
    print(hypotenuse(5.0, 12.0));
}
