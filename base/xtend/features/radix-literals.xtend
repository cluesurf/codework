class RadixLiterals {
    def static void main(String[] args) {
        // Xtend natively lexes hexadecimal (0x) literals and parses binary/octal via Integer.parseInt.
        val binary = Integer.parseInt("101010", 2)
        val octal = Integer.parseInt("52", 8)
        val hex = 0x2A
        val allEqual = binary == 42 && octal == 42 && hex == 42
        println(allEqual) // true
    }
}
