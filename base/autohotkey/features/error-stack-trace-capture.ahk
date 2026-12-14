#Requires AutoHotkey v2.0

ParseDigit(text) {
    if !RegExMatch(text, "^\d+$") {
        throw ValueError("InvalidDigit", -1, text)
    }
    return Integer(text)
}

ParsePort(text) => ParseDigit(text)

LoadPort(text) {
    try {
        return ParsePort(text)
    } catch ValueError as err {
        return err.Stack ; includes ParseDigit, ParsePort, LoadPort frames
    }
}

trace := LoadPort("x")
