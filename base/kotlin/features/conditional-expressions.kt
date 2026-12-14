fun classify(temp: Int): String {
    val tier = if (temp >= 30) "hot" else if (temp >= 15) "mild" else "cold"
    return tier
}

fun main() {
    println(classify(32))
    println(classify(20))
    println(classify(5))
}
