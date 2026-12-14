class Slot(shared variable Integer total) {}

void bumpSlot(Array<Slot> counts, Integer() getIndex) {
    Slot selectSlot() {
        assert (exists slot = counts[getIndex()]);
        return slot;
    }
    selectSlot().total += 5;
}

shared void run() {
    value counts = Array([Slot(10), Slot(20)]);
    variable Integer callCounter = 0;
    Integer nextIndex() {
        callCounter += 1;
        return 1;
    }
    bumpSlot(counts, nextIndex);
    print("counts=[``counts[0]?.total else 0``, ``counts[1]?.total else 0``] calls=``callCounter``");
}
