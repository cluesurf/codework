access(all) fun stringLengthOrMinusOne(_ value: AnyStruct): Int {
    if let text = value as? String {
        return text.length
    }
    return -1
}

access(all) fun main(): [Int] {
    return [
        stringLengthOrMinusOne("hello"),
        stringLengthOrMinusOne(42)
    ]
}
