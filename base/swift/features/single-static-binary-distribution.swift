// Static Linux build: swift build -c release --swift-sdk x86_64-swift-linux-musl
// Verify zero shared libraries: ldd .build/release/hello -> not a dynamic executable
func greet(_ name: String) -> String {
    "Hello, \(name)!"
}

print(greet("Ada"))
