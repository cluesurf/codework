funcdef uint IndexFn();

int callCounter = 0;

uint nextIndex() {
    callCounter++;
    return 1;
}

void bumpSlot(array<int> &inout counts, IndexFn@ getIndex) {
    counts[getIndex()] += 5;
}

void main() {
    array<int> counts = { 10, 20, 30 };
    bumpSlot(counts, @nextIndex);
    print("slot=" + counts[1] + " calls=" + callCounter + "\n");
}
