import ballerina/io;

function classifyScore(int score) returns string {
    string status;
    if score >= 50 {
        status = "high";
    } else {
        status = "low";
    }
    // Omitting the else assignment causes a compile-time uninitialized-variable error.
    return status;
}

public function main() {
    io:println(classifyScore(72));
    io:println(classifyScore(30));
}
