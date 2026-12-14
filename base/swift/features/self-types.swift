protocol Named {
    var name: String { get }
}

protocol Loggable where Self: Named {
    func formatLog() -> String
}

extension Loggable {
    func formatLog() -> String {
        "[\(name)] ready"
    }
}

struct Service: Named, Loggable {
    let name: String
}

print(Service(name: "api").formatLog())
// struct Orphan: Loggable {} fails compilation: 'Loggable' requires 'Named'
