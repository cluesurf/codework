import ballerina/io;

function classify(int temp) returns string {
    final string tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
    return tier;
}

public function main() {
    io:println(classify(32));
    io:println(classify(20));
    io:println(classify(5));
}
