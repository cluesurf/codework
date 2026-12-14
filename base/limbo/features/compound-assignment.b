callCounter := 0;

getIndex(): int {
    callCounter++;
    return 1;
}

bumpSlot(counts: array of int): (int, int) {
    counts[getIndex()] += 5;
    return (counts[1], callCounter);
}
