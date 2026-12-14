fn bumpSlot(counts, getIndex) {
    counts[getIndex.call()] += 5;
    counts
}

let callCounter = 0;
let getIndex = || {
    callCounter += 1;
    1
};

let updated = bumpSlot([10, 20, 30], getIndex);
print(updated[1]);  // 25
print(callCounter); // 1
