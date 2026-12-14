import ballerina/io;

function endsSum(int[] xs) returns int {
    match xs {
        [] => { return 0; }
        [var only] => { return only; }
        [var first, ...var tail] if tail.length() > 0 => {
            return first + tail[tail.length() - 1];
        }
        _ => { return 0; }
    }
}

public function main() {
    io:println(endsSum([10, 20, 30, 5]));
    io:println(endsSum([9]));
    io:println(endsSum([]));
}
