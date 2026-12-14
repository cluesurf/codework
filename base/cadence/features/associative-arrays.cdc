access(all) fun lookupUpdatedScore(_ name: String): Int {
    var scores: {String: Int} = {
        "ada": 95,
        "lin": 88,
        "sam": 91
    }
    scores["lin"] = 92
    return scores[name] ?? 0
}

access(all) fun main(): [Int] {
    return [lookupUpdatedScore("lin"), lookupUpdatedScore("ada")]
}
