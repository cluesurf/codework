enum ParseError: Error {
    case nonPositive(String)
}

func parsePositive(_ text: String) throws -> Int {
    guard let value = Int(text), value > 0 else {
        throw ParseError.nonPositive(text)
    }
    return value
}

func safePositive(_ text: String) -> Int {
    do {
        return try parsePositive(text)
    } catch {
        return 0
    }
}

print(safePositive("12"))
print(safePositive("-4"))
