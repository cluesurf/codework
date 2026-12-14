import ballerina/io;

function updateScore() returns int {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

public function main() {
    io:println(updateScore());
}
