import std.stdio : writeln;

void main() {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    writeln(before, " ", after, " ", counter);
}
