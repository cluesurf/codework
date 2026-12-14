fun main() {
    val maskA = 0b1100
    val maskB = 0b1010
    println(maskA and maskB)
    println(maskA or maskB)
    println(maskA xor maskB)
    println(maskA.inv() and 0b1111)
}
