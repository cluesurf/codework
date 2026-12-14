class Node: Equatable {
    let value: Int

    init(_ value: Int) {
        self.value = value
    }

    static func == (lhs: Node, rhs: Node) -> Bool {
        lhs.value == rhs.value
    }
}

let first = Node(1)
let second = Node(1)
let same = first
print(first == second, first === second)
print(first == same, first === same)
