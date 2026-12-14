fun findCity(code: String): String? {
    if (code == "BKY") {
        return "Berkeley";
    }
    return null;
}

fun resolveCity(code: String): String {
    let city: String? = findCity(code);
    if (city != null) {
        return city!!;
    }
    return "unknown";
}
