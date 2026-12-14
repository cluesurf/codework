float hypotenuse(float width, float height) {
    function(float:float) square = lambda(float value) {
        return value * value;
    };
    return sqrt(square(width) + square(height));
}

int main() {
    write("%.1f %.1f\n", hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0));
    return 0;
}
