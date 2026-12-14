interface Greeter {
    shared formal String greet(String name);
}

class FriendlyGreeter() satisfies Greeter {
    shared actual String greet(String name) => "Hello, ``name``!";
}

shared void run() {
    Greeter greeter = FriendlyGreeter();
    print(greeter.greet("Ada"));
}
