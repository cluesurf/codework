import ballerina/io;

function riskyCall(boolean triggerPanic) returns string {
    if triggerPanic {
        panic error("boom");
    }
    return "ok";
}

function safeCall(boolean triggerPanic) returns string {
    string|error outcome = trap riskyCall(triggerPanic);
    if outcome is error {
        return string `recovered: ${outcome.message()}`;
    }
    return outcome;
}

public function main() {
    io:println(safeCall(false));
    io:println(safeCall(true));
}
