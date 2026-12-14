func parsePositive(text) {
    value = int(text)
    if value <= 0 {
        oops("expected positive integer")
    }
    return value
}

func parseOrZero(text) {
    try {
        return parsePositive(text)
    } oops err {
        return 0
    }
}

print(parseOrZero("-4"))
print(parseOrZero("12"))
