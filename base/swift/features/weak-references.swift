final class Node {
    let label: String
    init(_ label: String) { self.label = label }
}

var strong: Node? = Node("cache")
weak var weakNode = strong
print(weakNode?.label ?? "nil")
strong = nil
print(weakNode?.label ?? "nil")
