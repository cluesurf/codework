import ballerina/io;

function bumpSlot(int[] counts, function () returns int getIndex) {
    counts[getIndex()] += 5;
}

public function main() {
    int[] counts = [10, 20];
    int callCounter = 0;
    bumpSlot(counts, function() returns int {
        callCounter += 1;
        return 1;
    });
    io:println(counts);
    io:println(callCounter);
}
