func describeAny(_ value: Any) -> String {
    switch value {
    case let number as Int:
        return String(number)
    case let text as String:
        return text
    case let flag as Bool:
        return String(flag)
    default:
        return String(describing: value)
    }
}

print(describeAny(42))
print(describeAny("ok"))
print(describeAny(true))
