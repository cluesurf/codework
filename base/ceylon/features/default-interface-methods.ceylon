interface Greeter {
    shared formal String name();
    shared default String welcome() => "Hello, ``name()``";
}

class PlainGreeter(String personName) satisfies Greeter {
    shared actual String name() => personName;
}

class FormalGreeter(String personName) satisfies Greeter {
    shared actual String name() => personName;
    shared actual String welcome() => "Greetings, Dr. ``name()``";
}

shared void run() {
    print(PlainGreeter("Mia").welcome());
    print(FormalGreeter("Mia").welcome());
}
