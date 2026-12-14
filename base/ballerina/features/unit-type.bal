import ballerina/io;

function recordPing() returns () {
    return ();
}

function verifyUnit() returns boolean {
    () done = recordPing();
    return done == ();
}

public function main() {
    io:println(verifyUnit());
}
