import std.stdio : writeln;

size_t totalChars(const(string)[] words) {
    size_t total = 0;
    foreach (word; words) {
        total += word.length;
    }
    return total;
}

void main() {
    writeln(totalChars(["ant", "bear", "cat"]), " ", totalChars([]));
}
