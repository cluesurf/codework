class Point {
    int x;
    Point(int x = 0) { this.x = x; }
}

void main() {
    Point originalValue(1);
    Point copyValue = originalValue;
    copyValue.x = 99;

    Point@ originalRef = Point(1);
    Point@ copyRef = @originalRef;
    copyRef.x = 99;

    print("value=" + originalValue.x + " ref=" + originalRef.x + "\n");
}
