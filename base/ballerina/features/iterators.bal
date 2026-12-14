import ballerina/io;

function oddSquareSum(int[] values) returns int {
    stream<int> oddSquares = stream from int n in values.toStream()
        where n % 2 != 0
        select n * n;
    int total = 0;
    foreach int squared in oddSquares {
        total += squared;
    }
    return total;
}

public function main() {
    io:println(oddSquareSum([1, 2, 3, 4, 5]));
}
