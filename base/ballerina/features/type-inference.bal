import ballerina/io;

public function main() {
    var numbers = [1, 2, 3];
    var doubled = from var n in numbers
        select n * 2;
    var total = 0;
    foreach var value in doubled {
        total += value;
    }
    io:println(total);
}
