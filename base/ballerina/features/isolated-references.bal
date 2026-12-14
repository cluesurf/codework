import ballerina/io;

isolated class Buffer {
    private string content;

    isolated function init(string initial) {
        self.content = initial;
    }

    isolated function appendBang() returns string {
        lock {
            self.content = self.content + "!";
            return self.content;
        }
    }
}

isolated function processIsolated(Buffer buffer) returns string {
    return buffer.appendBang();
}

public function main() returns error? {
    Buffer buffer = new ("hello");
    future<string> task = start processIsolated(buffer);
    io:println(check wait task);
}
