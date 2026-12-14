func describe(_ value: Int) -> String {
    "int: \(value)"
}

func describe(_ value: String) -> String {
    "text: \(value)"
}

func describe(_ first: Int, _ second: Int) -> String {
    "pair: \(first + second)"
}

print(describe(42))
print(describe("hi"))
print(describe(3, 4))
