// Freestanding Embedded Swift (zero OS runtime, zero libc linkage):
// swiftc -target armv7em-none-none-eabi -enable-experimental-feature Embedded -wmo -parse-as-library -c mmio.swift -o mmio.o
@_cdecl("add_mmio")
public func addMMIO(_ a: UInt32, _ b: UInt32) -> UInt32 {
    a &+ b
}
