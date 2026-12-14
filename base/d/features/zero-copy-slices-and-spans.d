import std.stdio : writeln;

void main() {
    int[5] data = [10, 20, 30, 40, 50];
    int[] middle = data[1 .. 4];
    int total = 0;
    foreach (value; middle) {
        total += value;
    }
    bool sameAddress = (&middle[0] == &data[1]);
    writeln(total, " ", sameAddress);
}
