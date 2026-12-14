import ballerina/io;

function recordSign(int n, string[] log) {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

public function main() {
    string[] log = [];
    recordSign(4, log);
    recordSign(0, log);
    recordSign(-9, log);
    io:println(log);
}
