protocol Greeter {
    func greet(_ name: String) -> String
}

struct FriendlyGreeter: Greeter {
    func greet(_ name: String) -> String {
        "Hello, \(name)!"
    }
}

let greeter: any Greeter = FriendlyGreeter()
print(greeter.greet("Ada"))
