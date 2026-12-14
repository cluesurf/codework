// Swift driver tracks fine-grained dependency queries across files:
// Editing ModuleB.swift reuses cached ModuleA.o / ModuleA.swiftmodule during `swift build`.
enum ModuleA {
    static func base() -> Int { 40 }
}

enum ModuleB {
    static func total() -> Int { ModuleA.base() + 2 }
}

print(ModuleB.total())
