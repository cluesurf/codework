import std.stdio : writeln;

struct LinearScale {
    int factor;
    int offset;

    this(int factor, int offset) {
        this.factor = factor;
        this.offset = offset;
    }

    int opCall(int input) const {
        return factor * input + offset;
    }
}

void main() {
    auto scale = LinearScale(3, 2);
    writeln(scale(5), " ", scale(0));
}
