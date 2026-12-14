access(all) fun resolveTimeout(_ timeout: Int?): Int {
    return timeout ?? 30
}

access(all) fun main(): [Int] {
    return [
        resolveTimeout(nil),
        resolveTimeout(0),
        resolveTimeout(10)
    ]
}
