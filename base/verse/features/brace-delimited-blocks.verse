Clamp(Value : int, Low : int, High : int) : int = {
    if (Value < Low) {
        return Low
    }
    if (Value > High) {
        return High
    }
    Value
}

RunClamp() : tuple(int, int, int) = {
    (Clamp(15, 0, 10), Clamp(-3, 0, 10), Clamp(7, 0, 10))
}
