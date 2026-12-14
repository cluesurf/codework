func parsePair(_ value: Int?) -> Int {
    guard let unwrapped = value else {
        return 0
    }
    return unwrapped * 2
}

print(parsePair(21))
print(parsePair(nil))
