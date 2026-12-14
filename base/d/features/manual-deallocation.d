import core.stdc.stdlib : free, malloc;
import std.stdio : writeln;

void main() {
    enum size_t count = 4;
    int* numbers = cast(int*) malloc(count * int.sizeof);
    assert(numbers !is null);
    numbers[0 .. count] = [5, 10, 15, 20];

    int total = 0;
    foreach (value; numbers[0 .. count]) {
        total += value;
    }

    free(numbers);
    numbers = null;
    writeln(total, " ", numbers is null);
}
