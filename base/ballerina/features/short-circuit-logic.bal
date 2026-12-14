import ballerina/io;

int probeCount = 0;

function safeDivides(int divisor, int dividend) returns boolean {
    return divisor != 0 && (dividend % divisor == 0);
}

function probeSideEffect() returns boolean {
    probeCount += 1;
    return true;
}

public function main() {
    boolean divides = safeDivides(0, 10);
    boolean skipped = true || probeSideEffect();
    io:println(divides);
    io:println(skipped);
    io:println(probeCount);
}
