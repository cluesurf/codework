// Build shared library: swiftc -emit-library -O math.swift -o libmath.dylib
@_cdecl("multiplyValues")
public func multiplyValues(_ a: Int32, _ b: Int32) -> Int32 {
    a * b
}
