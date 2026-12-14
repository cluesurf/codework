import ballerina/io;

function sumEvenRange(int startValue, int endValue, int step) returns int {
    int total = 0;
    foreach int n in startValue ... endValue {
        if (n - startValue) % step == 0 {
            total += n;
        }
    }
    return total;
}

public function main() {
    io:println(sumEvenRange(2, 10, 2));
}
