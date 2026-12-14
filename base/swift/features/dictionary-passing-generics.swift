protocol Showable {
    func show() -> String
}

extension Int: Showable {
    func show() -> String { String(self) }
}

extension Bool: Showable {
    func show() -> String { self ? "true" : "false" }
}

// Compiled once using a runtime protocol witness table for T: Showable.
func renderTwice<T: Showable>(_ item: T) -> String {
    "\(item.show()), \(item.show())"
}

print(renderTwice(7))
print(renderTwice(true))
