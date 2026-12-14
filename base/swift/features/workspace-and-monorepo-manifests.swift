// Package.swift coordinates multiple targets under one Package.resolved lockfile:
// .library(name: "math-lib", targets: ["MathLib"]),
// .executableTarget(name: "app-bin", dependencies: ["MathLib"])
enum MathLib {
    static func add(_ a: Int, _ b: Int) -> Int { a + b }
}

print(MathLib.add(2, 3))
