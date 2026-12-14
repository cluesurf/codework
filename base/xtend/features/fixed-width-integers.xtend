class FixedWidthIntegers {
    def static void main(String[] args) {
        val byte small = 127
        val char port = 65535 as char
        val long counter = 1_000_000_000_000L
        println("byte=" + small + " (" + Byte.BYTES + "B)")
        println("uint16=" + (port as int) + " (" + Character.BYTES + "B)")
        println("int64=" + counter + " (" + Long.BYTES + "B)")
    }
}
