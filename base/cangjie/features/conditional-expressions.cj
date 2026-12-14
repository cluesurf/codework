func classify(temp: Int64): String {
    let tier = if (temp >= 30) {
        "hot"
    } else if (temp >= 15) {
        "mild"
    } else {
        "cold"
    }
    return tier
}

main() {
    println(classify(32))
    println(classify(20))
    println(classify(5))
}
