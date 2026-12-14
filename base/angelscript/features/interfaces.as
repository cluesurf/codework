interface Greeter {
    string greet(const string &in name) const;
}

class FriendlyGreeter : Greeter {
    string greet(const string &in name) const {
        return "Hello, " + name + "!";
    }
}

void main() {
    Greeter@ greeter = FriendlyGreeter();
    print(greeter.greet("Ada") + "\n");
}
