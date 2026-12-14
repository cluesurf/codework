import ballerina/io;

final map<int> PORTS = {
    "http": 80,
    "https": 443,
    "ssh": 22
};

function lookupPort(string scheme) returns int? {
    return PORTS[scheme];
}

public function main() {
    io:println(lookupPort("https"));
    io:println(lookupPort("ssh"));
}
