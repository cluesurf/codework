protocol Greeter {
    var name: String { get }
    func welcome() -> String
}

extension Greeter {
    func welcome() -> String { "Hello, \(name)" }
}

struct PlainGreeter: Greeter {
    let name: String
}

struct FormalGreeter: Greeter {
    let name: String
    func welcome() -> String { "Greetings, Dr. \(name)" }
}

print(PlainGreeter(name: "Mia").welcome())
print(FormalGreeter(name: "Mia").welcome())
