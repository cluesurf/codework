import std.stdio : writeln;

void main() {
    int count = 10;
    int* pointer = &count;
    *pointer = 25;
    writeln(count);
}
