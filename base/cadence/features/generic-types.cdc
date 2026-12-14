// Cadence lacks user-defined parametric type parameters, so generic helpers
// accept `AnyStruct` collections paired with typed downcast wrappers.
access(all) fun firstOrDefault(_ items: [AnyStruct], _ fallback: AnyStruct): AnyStruct {
    if items.length == 0 {
        return fallback
    }
    return items[0]
}

access(all) fun firstInt(_ items: [Int], _ fallback: Int): Int {
    var boxed: [AnyStruct] = []
    for item in items {
        boxed.append(item)
    }
    return firstOrDefault(boxed, fallback) as? Int ?? fallback
}

access(all) fun firstString(_ items: [String], _ fallback: String): String {
    var boxed: [AnyStruct] = []
    for item in items {
        boxed.append(item)
    }
    return firstOrDefault(boxed, fallback) as? String ?? fallback
}

access(all) fun main(): [AnyStruct] {
    return [firstInt([10, 20], 0), firstString([], "none")]
}
