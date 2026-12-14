typedef array(float) Point2D;

float manhattan(Point2D point) {
    return abs(point[0]) + abs(point[1]);
}

int main() {
    array(float) coordinates = ({ 3.0, 4.0 });
    write("%.1f\n", manhattan(coordinates));
    return 0;
}
