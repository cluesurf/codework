class RadixLiterals {
  static Void main() {
    // Fantom supports 0b binary and 0x hex literals; octal parses with radix 8.
    binary := 0b101010
    octal := Int.fromStr("52", 8)
    hexadecimal := 0x2A
    echo("$binary $octal $hexadecimal equal=${binary == octal && octal == hexadecimal}")
  }
}
