import ballerina/io;
import myorg/math;
import myorg/math.test as mathTest;

// Package layout:
//   modules/math/math.bal      -> public function square(int x) returns int
//   modules/math.test/test.bal -> public function runAssertions() returns boolean
public function main() {
    io:println(math:square(5));
    io:println(mathTest:runAssertions());
}
