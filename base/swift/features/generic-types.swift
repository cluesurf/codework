func firstOrDefault<T>(_ items: [T], fallback: T) -> T {
    items.first ?? fallback
}

let firstNumber = firstOrDefault([10, 20], fallback: 0)
let firstLabel = firstOrDefault([String](), fallback: "none")
print(firstNumber, firstLabel)
