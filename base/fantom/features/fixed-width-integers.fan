class FixedWidthIntegers {
  static Void main() {
    // Fantom Int is fixed 64-bit; Buf packs exact 1-, 2-, and 8-byte widths.
    smallBuf := Buf().write(127).flip
    portBuf := Buf().writeI2(65535).flip
    counterBuf := Buf().writeI8(1_000_000_000_000).flip

    echo("Int8 size=${smallBuf.size} val=${smallBuf.in.readS1}")
    echo("UInt16 size=${portBuf.size} val=${portBuf.in.readU2}")
    echo("Int64 size=${counterBuf.size} val=${counterBuf.in.readS8}")
  }
}
