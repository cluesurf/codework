func shadowDemo() -> Int {
    let value = "42"
    if let value = Int(value) {
        let doubled = value * 2
        do {
            let value = doubled
            return value
        }
    }
    return 0
}

print(shadowDemo())
