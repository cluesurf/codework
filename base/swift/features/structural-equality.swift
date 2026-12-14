struct Node: Equatable {
    let label: String
    let children: [Int]
}

let first = Node(label: "a", children: [1, 2])
let second = Node(label: "a", children: [1, 2])
let different = Node(label: "a", children: [1, 3])
print(first == second)
print(first == different)
