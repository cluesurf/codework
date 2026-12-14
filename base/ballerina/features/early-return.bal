import ballerina/io;

function firstEven(int[] nums) returns int {
    foreach int n in nums {
        if n % 2 == 0 {
            return n;
        }
    }
    return -1;
}

public function main() {
    io:println(firstEven([1, 3, 8, 10]));
    io:println(firstEven([1, 3, 5]));
}
