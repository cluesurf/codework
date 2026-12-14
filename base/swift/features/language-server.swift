// SourceKit-LSP provides hover signature `public func greet(_ name: String) -> String`
// and go-to-definition across Swift packages over LSP.
public func greet(_ name: String) -> String {
    "Hello, \(name)!"
}

print(greet("Ada"))
