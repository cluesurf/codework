access(all) fun describeAny(_ value: AnyStruct): String {
    if let number = value as? Int {
        return number.toString()
    }
    if let text = value as? String {
        return text
    }
    if let flag = value as? Bool {
        return flag ? "true" : "false"
    }
    return value.getType().identifier
}

access(all) fun main(): [String] {
    return [
        describeAny(42),
        describeAny("ok"),
        describeAny(true)
    ]
}
