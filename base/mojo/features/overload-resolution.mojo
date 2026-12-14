fn describe(value: Int) -> String:
    return t"int: {value}"


fn describe(value: String) -> String:
    return t"text: {value}"


fn describe(first: Int, second: Int) -> String:
    return t"pair: {first + second}"


fn main():
    print(describe(42))
    print(describe("hi"))
    print(describe(3, 4))
