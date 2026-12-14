import ballerina/io;

int total = 10;

function blockScopeDemo() returns [int, int] {
    int innerTotal = 0;
    do {
        int total = 25;
        innerTotal = total;
    }
    return [innerTotal, total];
}

public function main() {
    io:println(blockScopeDemo());
}
