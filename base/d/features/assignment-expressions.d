import std.stdio : writeln;

size_t countLongWords(const(string)[] words) {
    size_t count = 0;
    size_t wordLength = 0;
    foreach (word; words) {
        if ((wordLength = word.length) > 3) {
            count++;
        }
    }
    return count;
}

void main() {
    writeln(countLongWords(["cat", "apple", "dog", "banana"]));
    writeln(countLongWords(["a", "to", "be"]));
}
