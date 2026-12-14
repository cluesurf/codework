// Package.swift defines targets directly in Swift:
// .executableTarget(name: "greet-cli", path: "Sources/greet-cli")
// Build native binary: swift build --product greet-cli
func greet(_ name: String) -> String {
    "Hello, \(name)!"
}

print(greet("Ada"))
