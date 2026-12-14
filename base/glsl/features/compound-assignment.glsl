#version 460 core

int callCounter = 0;

int getIndex() {
    callCounter += 1;
    return 1;
}

void bumpSlot(inout int counts[4]) {
    // getIndex() is evaluated once and adds 5 in place
    counts[getIndex()] += 5;
}
