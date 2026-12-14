protocol Renderable {
    func render() -> String
}

struct TextNode: Renderable {
    let text: String
    func render() -> String { text }
}

struct NumberNode: Renderable {
    let value: Int
    func render() -> String { String(value) }
}

let items: [any Renderable] = [TextNode(text: "hi"), NumberNode(value: 9)]
print(items.map { $0.render() })
