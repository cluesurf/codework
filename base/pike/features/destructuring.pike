class Point {
    int x;
    int y;

    protected void create(int x_value, int y_value) {
        x = x_value;
        y = y_value;
    }

    array(int) to_pair() {
        return ({ x, y });
    }
}

int main() {
    Point point = Point(3, 4);
    [int x, int y] = point->to_pair();
    [string name, int score] = ({ "Ada", 42 });
    write("x=%d y=%d name=%s score=%d\n", x, y, name, score);
    return 0;
}
