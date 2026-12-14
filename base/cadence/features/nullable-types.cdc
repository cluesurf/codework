access(all) fun findNick(_ id: Int): String? {
    if id == 1 {
        return "ada"
    }
    return nil
}

access(all) fun nickLength(_ id: Int): Int {
    if let nick = findNick(id) {
        return nick.length
    }
    return 0
}

access(all) fun main(): [Int] {
    return [nickLength(1), nickLength(9)]
}
