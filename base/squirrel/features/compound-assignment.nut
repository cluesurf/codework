local callCounter = 0;

function getIndex() {
    callCounter++;
    return 1;
}

function bumpSlot(counts, picker) {
    counts[picker()] += 5;
}

local counts = [10, 20, 30];
bumpSlot(counts, getIndex);
print(counts[1] + " calls=" + callCounter + "\n");
