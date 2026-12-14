// Compile with ABI stability: swiftc -emit-library -enable-library-evolution color.swift
@frozen
public struct Color {
    public var red: UInt8
    public var green: UInt8
    public var blue: UInt8

    public init(red: UInt8, green: UInt8, blue: UInt8) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

public func luminance(_ color: Color) -> UInt8 {
    UInt8((Int(color.red) + Int(color.green) + Int(color.blue)) / 3)
}

print(luminance(Color(red: 128, green: 128, blue: 128)))
