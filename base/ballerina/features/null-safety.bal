import ballerina/io;

function findCity(string code) returns string? {
    if code == "BKY" {
        return "Berkeley";
    }
    return ();
}

function cityOrUnknown(string code) returns string {
    string? city = findCity(code);
    return city is string ? city : "unknown";
}

public function main() {
    io:println(cityOrUnknown("BKY"));
    io:println(cityOrUnknown("ZZZ"));
}
