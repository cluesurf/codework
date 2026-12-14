interface Greeter {
    func greet(name: String): String
}

class FriendlyGreeter <: Greeter {
    public func greet(name: String): String {
        return "Hello, ${name}!"
    }
}

func announce(greeter: Greeter, person: String): String {
    return greeter.greet(person)
}

main() {
    let greeter: Greeter = FriendlyGreeter()
    println(announce(greeter, "Ada"))
}
