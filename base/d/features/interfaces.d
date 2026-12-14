import std.stdio : writeln;

interface Greeter {
    string greet(string name);
}

class FriendlyGreeter : Greeter {
    string greet(string name) {
        return "Hello, " ~ name ~ "!";
    }
}

void main() {
    Greeter greeter = new FriendlyGreeter();
    writeln(greeter.greet("Ada"));
}
