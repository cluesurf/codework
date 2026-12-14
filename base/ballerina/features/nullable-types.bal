import ballerina/io;

function findNick(int id) returns string? {
    if id == 1 {
        return "ada";
    }
    return ();
}

function nickLength(int id) returns int {
    string? nick = findNick(id);
    if nick is string {
        return nick.length();
    }
    return 0;
}

public function main() {
    io:println(nickLength(1));
    io:println(nickLength(9));
}
