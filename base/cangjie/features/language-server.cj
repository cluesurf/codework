// Cangjie's official LSPServer provides hover signature
// `public func greet(name: String): String` and go-to-definition over LSP.
public func greet(name: String): String {
    return "Hello, ${name}!"
}

main() {
    println(greet("Ada"))
}
