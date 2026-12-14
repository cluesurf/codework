struct Box<T> {
    let value: T
}

extension Box: Equatable where T: Equatable {}

struct Opaque {
    let raw: Int
}

print(Box(value: 5) == Box(value: 5))
print(Box(value: 5) == Box(value: 6))
// Box(value: Opaque(raw: 1)) == Box(value: Opaque(raw: 1)) fails to compile.
