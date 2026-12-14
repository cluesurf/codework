import ballerina/io;

# Doubles the given integer value.
#
# + n - The integer input to double
# + return - Twice the value of `n`
public function double(int n) returns int {
    return n * 2;
}

public function main() {
    io:println(double(6));
}
