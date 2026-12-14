import ballerina/io;

public function main(string... arguments) returns error? {
    if arguments.length() < 1 {
        return error("missing input file");
    }
    int topCount = 10;
    if arguments.length() >= 2 {
        topCount = check int:fromString(arguments[1]);
    }
    byte[] content = check io:fileReadBytes(arguments[0]);
    [WordEntry[], int, int] [topEntries, totalWords, uniqueWords] = countWords(content, topCount);
    foreach WordEntry entry in topEntries {
        io:println(string `${entry.word} ${entry.count}`);
    }
    io:println(string `total ${totalWords} unique ${uniqueWords}`);
}
