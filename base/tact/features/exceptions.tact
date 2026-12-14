fun parsePositive(text: String): Int {
    if (text == "12") {
        return 12;
    }
    throw(101);
}

fun safeParsePositive(text: String): Int {
    try {
        return parsePositive(text);
    } catch (exitCode) {
        return 0;
    }
}
