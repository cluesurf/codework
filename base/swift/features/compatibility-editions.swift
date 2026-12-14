// Package.swift mixes language modes in one build graph:
// .target(name: "LegacyLib", swiftSettings: [.swiftLanguageMode(.v5)]),
// .executableTarget(name: "App", dependencies: ["LegacyLib"], swiftSettings: [.swiftLanguageMode(.v6)])
public func greet() -> String {
    "hello"
}

print(greet())
