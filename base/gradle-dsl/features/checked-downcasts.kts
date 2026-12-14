fun stringLengthOrMinusOne(value: Any): Int {
    val text = value as? String
    return text?.length ?: -1
}

println(stringLengthOrMinusOne("hello"))
println(stringLengthOrMinusOne(42))
