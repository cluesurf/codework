import ballerina/io;

class SecretCounter {
    private int count = 0;

    public function next() returns int {
        self.count += 1;
        return self.count;
    }
}

public function main() {
    SecretCounter counter = new ();
    io:println(counter.next());
    io:println(counter.next());
    // int leaked = counter.count; // Compile error: cannot access private field 'count'
}
