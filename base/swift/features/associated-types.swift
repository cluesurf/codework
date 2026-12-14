protocol Container {
    associatedtype Item
    func get() -> Item
}

struct IntBox: Container {
    let value: Int
    func get() -> Int { value }
}

print(IntBox(value: 42).get())
