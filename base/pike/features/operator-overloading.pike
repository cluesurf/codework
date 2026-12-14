class Vec2 {
    int x;
    int y;

    protected void create(int x_value, int y_value) {
        x = x_value;
        y = y_value;
    }

    protected this_program `+(this_program other) {
        return this_program(x + other->x, y + other->y);
    }
}

int main() {
    Vec2 total = Vec2(1, 2) + Vec2(3, 4);
    write("Vec2(%d, %d)\n", total->x, total->y);
    return 0;
}
