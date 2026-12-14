// Compile to WebAssembly: swiftc -target wasm32-unknown-wasi add.swift -o add.wasm
@_cdecl("add")
public func add(_ a: Int32, _ b: Int32) -> Int32 {
    a + b
}
