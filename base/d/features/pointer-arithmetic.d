import std.stdio : writeln;

void main() {
    int[4] values = [10, 20, 30, 40];
    int* pointer = &values[0];
    int third = *(pointer + 2);
    ptrdiff_t distance = (pointer + 3) - pointer;
    writeln(third, " ", distance);
}
