import ballerina/io;

function classifyScore(int score) returns string {
    match score {
        100 => { return "perfect"; }
        var s if s >= 80 && s <= 99 => { return "strong"; }
        var s if s >= 60 && s <= 79 => { return "passing"; }
        _ => { return "retry"; }
    }
}

public function main() {
    io:println(classifyScore(100));
    io:println(classifyScore(88));
    io:println(classifyScore(65));
    io:println(classifyScore(42));
}
