access(all) struct SignLog {
    access(all) var entries: [String]

    init() {
        self.entries = []
    }

    access(all) fun recordSign(_ n: Int) {
        if n > 0 {
            self.entries.append("pos")
        } else if n == 0 {
            self.entries.append("zero")
        } else {
            self.entries.append("neg")
        }
    }
}

access(all) fun main(): [String] {
    let log = SignLog()
    log.recordSign(4)
    log.recordSign(0)
    log.recordSign(-9)
    return log.entries
}
