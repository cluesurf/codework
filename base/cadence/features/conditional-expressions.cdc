access(all) fun classify(_ temp: Int): String {
    let tier: String = temp >= 30
        ? "hot"
        : (temp >= 15 ? "mild" : "cold")
    return tier
}

access(all) fun main(): [String] {
    return [classify(32), classify(20), classify(5)]
}
