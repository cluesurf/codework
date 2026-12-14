access(all) struct interface Greeter {
    access(all) view fun greet(_ name: String): String
}

access(all) struct FriendlyGreeter: Greeter {
    access(all) view fun greet(_ name: String): String {
        return "Hello, ".concat(name).concat("!")
    }
}

access(all) fun invokeGreeter(_ greeter: {Greeter}): String {
    return greeter.greet("Ada")
}

access(all) fun main(): String {
    return invokeGreeter(FriendlyGreeter())
}
