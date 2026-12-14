fun main() {
    val small: Byte = 127
    val port: UShort = 65535u
    val counter: Long = 1_000_000_000_000L
    println("Byte: value=$small, bytes=${Byte.SIZE_BYTES}, max=${Byte.MAX_VALUE}")
    println("UShort: value=$port, bytes=${UShort.SIZE_BYTES}, max=${UShort.MAX_VALUE}")
    println("Long: value=$counter, bytes=${Long.SIZE_BYTES}")
}
