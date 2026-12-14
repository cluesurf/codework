func findCity(code: String): ?String {
    if (code == "BKY") {
        return Some("Berkeley")
    }
    return None
}

func cityOrUnknown(code: String): String {
    return findCity(code) ?? "unknown"
}

main() {
    println(cityOrUnknown("BKY"))
    println(cityOrUnknown("ZZZ"))
}
