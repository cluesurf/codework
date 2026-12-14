func stringLengthOrMinusOne(_ value: Any) -> Int {
    if let text = value as? String {
        return text.count
    }
    return -1
}

print(stringLengthOrMinusOne("hello"))
print(stringLengthOrMinusOne(42))
