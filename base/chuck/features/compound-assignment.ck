0 => int callCounter;

fun int getIndex() {
    callCounter++;
    return 1;
}

fun void bumpSlot(int counts[]) {
    5 +=> counts[getIndex()];
}

[10, 20, 30] @=> int counts[];
bumpSlot(counts);
<<< counts[1], callCounter >>>; // 25 1
