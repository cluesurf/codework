import ballerina/io;

isolated function sumSlice(readonly & int[] values) returns int {
    int total = 0;
    foreach int n in values {
        total += n;
    }
    return total;
}

function parallelReadSum(readonly & int[] values) returns int[]|error {
    future<int> first = start sumSlice(values);
    future<int> second = start sumSlice(values);
    return [check wait first, check wait second];
}

public function main() returns error? {
    readonly & int[] data = [2, 4, 6];
    io:println(check parallelReadSum(data));
    // Sharing unsynchronized mutable state in an isolated function fails compile-time isolation checks.
}
