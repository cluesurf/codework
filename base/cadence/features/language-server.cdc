// Official Flow CLI language server (`flow cadence language-server`) resolves
// hover signatures and go-to-definition for Cadence declarations.
access(all) view fun greet(_ name: String): String {
    return "Hello, \(name)!"
}

access(all) fun main(): String {
    return greet("Ada")
}
