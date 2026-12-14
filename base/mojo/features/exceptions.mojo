fn parse_positive(text: String) raises -> Int:
    var value = atol(text)
    if value <= 0:
        raise Error("expected positive integer")
    return value


fn safe_positive(text: String) -> Int:
    try:
        return parse_positive(text)
    except:
        return 0


fn main():
    print(safe_positive("12"))
    print(safe_positive("-4"))
