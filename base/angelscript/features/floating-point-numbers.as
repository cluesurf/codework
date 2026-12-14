double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

void main() {
    double area = circleArea(2.5);
    double inf = 1.0 / 0.0;
    double nan = 0.0 / 0.0;
    print(area + " inf=" + inf + " nanCheck=" + (nan != nan) + "\n");
}
