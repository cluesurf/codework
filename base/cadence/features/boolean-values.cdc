access(all) fun main(): [Bool] {
    let isReady: Bool = true
    let hasError: Bool = false

    let ok: Bool = isReady && !hasError
    let failed: Bool = !isReady || hasError
    let compare: Bool = false || (3 > 5)
    let isBoolType: Bool = true.getType() == Type<Bool>()
    // Integers such as `1` cannot be used where `Bool` is required.
    return [ok, failed, compare, isBoolType]
}
