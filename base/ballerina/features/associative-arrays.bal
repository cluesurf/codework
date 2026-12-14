import ballerina/io;

function lookupUpdatedScore(string name) returns int? {
    map<int> scores = {"ada": 95, "lin": 88, "sam": 91};
    scores["lin"] = 92;
    return scores[name];
}

public function main() {
    io:println(lookupUpdatedScore("lin"));
    io:println(lookupUpdatedScore("ada"));
}
