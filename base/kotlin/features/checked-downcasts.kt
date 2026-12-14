fun stringLengthOrMinusOne(value: Any): Int {
    val text = value as? String ?: return -1
    return text.length
}

fun main() {
    println(stringLengthOrMinusOne("hello"))
    println(stringLengthOrMinusOne(42))
}
