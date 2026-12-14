import ballerina/io;

const READY_TAG = "ready";

function acceptOnlyReady(READY_TAG tag) returns boolean {
    return tag == READY_TAG;
}

public function main() {
    io:println(acceptOnlyReady(READY_TAG));
    // acceptOnlyReady("pending"); // Compile error: expected '"ready"'
}
