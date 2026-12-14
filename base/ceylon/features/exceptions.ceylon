Integer parsePositive(String text) {
    value parsed = Integer.parse(text);
    if (is ParseException parsed) {
        throw Exception("Invalid integer: ``text``");
    }
    if (parsed <= 0) {
        throw Exception("Must be positive: ``parsed``");
    }
    return parsed;
}

Integer safePositive(String text) {
    try {
        return parsePositive(text);
    } catch (Exception error) {
        return 0;
    }
}

shared void run() {
    print(safePositive("12"));
    print(safePositive("-4"));
}
