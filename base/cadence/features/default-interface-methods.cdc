access(all) struct interface Greeter {
    access(all) view fun name(): String

    access(all) view fun welcome(): String {
        return "Hello, ".concat(self.name())
    }
}

access(all) struct PlainGreeter: Greeter {
    access(all) let person: String
    init(_ person: String) { self.person = person }
    access(all) view fun name(): String { return self.person }
}

access(all) struct FormalGreeter: Greeter {
    access(all) let person: String
    init(_ person: String) { self.person = person }
    access(all) view fun name(): String { return self.person }
    access(all) view fun welcome(): String {
        return "Greetings, Dr. ".concat(self.name())
    }
}

access(all) fun main(): [String] {
    return [PlainGreeter("Mia").welcome(), FormalGreeter("Mia").welcome()]
}
