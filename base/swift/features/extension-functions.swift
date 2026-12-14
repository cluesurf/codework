extension String {
    func words() -> [String] {
        split(separator: " ").map(String.init)
    }
}

let parts = "alpha beta gamma".words()
print(parts)
print(parts.count)
