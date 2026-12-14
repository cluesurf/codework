import std.convert.*

func parsePositive(text: String): Int64 {
    let value = Int64.parse(text)
    if (value <= 0) {
        throw IllegalArgumentException("Expected positive integer: ${text}")
    }
    return value
}

func safePositive(text: String): Int64 {
    try {
        return parsePositive(text)
    } catch (_: Exception) {
        return 0
    }
}

main() {
    println(safePositive("12"))
    println(safePositive("-4"))
}
