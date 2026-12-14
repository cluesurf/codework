import ballerina/io;

function handle(map<anydata> event) returns int {
    match event {
        {"type": "click", "x": var x} if x is int => {
            return x;
        }
        _ => {
            return -1;
        }
    }
}

public function main() {
    io:println(handle({"type": "click", "x": 42, "y": 9}));
    io:println(handle({"type": "hover", "x": 10}));
}
