protocol Printable {
    func render() -> String
}

extension Int: Printable {
    func render() -> String { String(self) }
}

extension Bool: Printable {
    func render() -> String { self ? "true" : "false" }
}

func formatPair<A: Printable, B: Printable>(_ first: A, _ second: B) -> String {
    "\(first.render()), \(second.render())"
}

print(formatPair(7, true))
