import std.stdio : writeln;

struct FixedVec(T, size_t N) {
    T[N] data;

    size_t length() const {
        return N;
    }

    static if (N > 0) {
        T head() const {
            return data[0];
        }
    }
}

void main() {
    auto vector = FixedVec!(int, 3)([1, 2, 3]);
    writeln(vector.length, " ", vector.head);
}
