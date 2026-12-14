fun main() {
    val binary = 0b101010
    val hex = 0x2A
    // Kotlin provides binary and hexadecimal literals; octal uses radix-8 parsing
    val octal = "52".toInt(8)
    println(binary == 42 && octal == 42 && hex == 42)
    println("$binary, $octal, $hex")
}
