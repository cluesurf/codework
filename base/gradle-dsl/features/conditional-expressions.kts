fun classify(temperature: Int): String {
    val tier = if (temperature >= 30) {
        "hot"
    } else if (temperature >= 15) {
        "mild"
    } else {
        "cold"
    }
    return tier
}

println(classify(32))
println(classify(20))
println(classify(5))
