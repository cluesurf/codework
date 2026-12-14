import ballerina/io;

function displayName(json nickname) returns string {
    if nickname is () {
        return "guest";
    }
    return nickname.toString();
}

public function main() {
    json nickname = null;
    io:println(displayName(nickname));
    io:println(displayName("Ada"));
}
