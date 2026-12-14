def parsePositive(text :String) :int {
    def value := __makeInt(text)
    if (value <= 0) {
        throw("expected positive integer")
    }
    return value
}

def parseOrZero(text :String) :int {
    return try { parsePositive(text) } catch _ { 0 }
}

println([parseOrZero("-4"), parseOrZero("12")])
