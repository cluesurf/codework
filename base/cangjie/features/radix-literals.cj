main() {
    let binary = 0b101010
    let octal = 0o52
    let hex = 0x2A
    let allEqual = (binary == 42) && (octal == 42) && (hex == 42)
    println("${binary}, ${octal}, ${hex}, equal=${allEqual}")
}
