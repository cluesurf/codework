import ballerina/io;

function isWeekend(string day) returns boolean {
    match day {
        "Sat"|"Sun" => { return true; }
        _ => { return false; }
    }
}

public function main() {
    io:println(isWeekend("Sat"));
    io:println(isWeekend("Sun"));
    io:println(isWeekend("Mon"));
}
