func describeAny(_ obj: Any) -> Int {
    switch obj {
    case let n as Int:
        return n * 2
    case let s as String:
        return s.count
    default:
        return 0
    }
}

print(describeAny(21))
print(describeAny("hello"))
print(describeAny(true))
