function bumpSlot(counts, getIndex) {
    counts[getIndex()] += 5;
}

var state = { calls: 0 };
var getIndex = method(state, function() {
    calls += 1;
    return 1;
});
var counts = [10, 20, 30];
bumpSlot(counts, getIndex);
