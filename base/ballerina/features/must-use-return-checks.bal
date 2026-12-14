import ballerina/io;

function saveRecord(int id) returns boolean|error {
    if id <= 0 {
        return error("invalid record id");
    }
    return true;
}

public function main() {
    // saveRecord(1); // Compile error: return value of type 'boolean|error' cannot be ignored
    boolean|error status = saveRecord(1);
    io:println(status);
}
