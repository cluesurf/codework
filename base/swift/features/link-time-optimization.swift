// Enable whole-program LTO across translation units:
// swiftc -O -lto=llvm-full math_unit.swift main_unit.swift -o app
@inlinable
public func doubleVal(_ x: Int) -> Int {
    x * 2
}

print(doubleVal(21))
