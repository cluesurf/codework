access(all) fun findCity(_ code: String): String? {
    if code == "BKY" {
        return "Berkeley"
    }
    return nil
}

access(all) fun cityOrUnknown(_ code: String): String {
    return findCity(code) ?? "unknown"
}

access(all) fun main(): [String] {
    return [cityOrUnknown("BKY"), cityOrUnknown("ZZZ")]
}
