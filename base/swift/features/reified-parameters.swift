func filterByType<T>(_ items: [Any], as type: T.Type = T.self) -> [T] {
    items.compactMap { $0 as? T }
}

let mixed: [Any] = [1, "red", 2, "blue"]
let strings: [String] = filterByType(mixed)
let integers: [Int] = filterByType(mixed)
print(strings)
print(integers)
