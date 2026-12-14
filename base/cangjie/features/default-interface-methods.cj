interface Greeter {
    func name(): String

    func welcome(): String {
        return "Hello, ${name()}"
    }
}

class PlainGreeter <: Greeter {
    public PlainGreeter(private let person: String) {}
    public func name(): String { return this.person }
}

class FormalGreeter <: Greeter {
    public FormalGreeter(private let person: String) {}
    public func name(): String { return this.person }
    public func welcome(): String { return "Greetings, Dr. ${name()}" }
}

main() {
    println(PlainGreeter("Mia").welcome())
    println(FormalGreeter("Mia").welcome())
}
