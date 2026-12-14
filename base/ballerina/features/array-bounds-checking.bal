import ballerina/io;

function readAt(int[] nums, int index) returns int|error {
    return trap nums[index];
}

public function main() {
    int[] nums = [10, 20, 30];
    io:println(readAt(nums, 2));
    io:println(readAt(nums, 5));
}
