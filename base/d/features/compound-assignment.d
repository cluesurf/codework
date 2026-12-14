import std.stdio : writeln;

void bumpSlot(int[] counts, size_t delegate() getIndex) {
    counts[getIndex()] += 5;
}

void main() {
    int[] counts = [10, 20];
    int callCounter = 0;
    bumpSlot(counts, {
        callCounter++;
        return 1;
    });
    writeln(counts, " ", callCounter);
}
