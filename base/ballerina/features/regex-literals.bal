import ballerina/io;

final string:RegExp SEMVER = re `\d+\.\d+\.\d+`;

function matches(string text) returns boolean {
    return SEMVER.isFullMatch(text);
}

public function main() {
    io:println(matches("1.4.2"));
    io:println(matches("v1.4"));
}
