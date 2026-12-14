import ballerina/io;

function formatSummary(record {| string name; int score; |} entry) returns string {
    return string `${entry.name}: ${entry.score}`;
}

public function main() {
    io:println(formatSummary({name: "Ada", score: 95}));
}
