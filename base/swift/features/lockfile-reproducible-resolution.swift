// Package.swift declares: .package(url: "https://example.com/helper-lib.git", from: "1.0.0")
// Generate lockfile: swift package resolve (writes Package.resolved with exact revision)
// Reproducible build: swift build --disable-automatic-resolution
enum HelperLib {
    static let version = "1.0.0"
}

print("locked helper-lib \(HelperLib.version)")
