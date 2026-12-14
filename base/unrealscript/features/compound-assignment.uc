class SlotCounter extends Object;

var int CallCounter;
delegate int IndexProvider();

function int NextIndex() {
    CallCounter++;
    return 1;
}

function BumpSlot(out array<int> Counts, delegate<IndexProvider> GetIndex) {
    Counts[GetIndex()] += 5;
}
