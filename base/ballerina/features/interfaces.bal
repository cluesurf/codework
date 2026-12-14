import ballerina/io;

type Greeter object {
    public function greet(string name) returns string;
};

class FriendlyGreeter {
    *Greeter;

    public function greet(string name) returns string {
        return string `Hello, ${name}!`;
    }
}

function welcome(Greeter greeter, string name) returns string {
    return greeter.greet(name);
}

public function main() {
    Greeter greeter = new FriendlyGreeter();
    io:println(welcome(greeter, "Ada"));
}
