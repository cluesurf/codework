func recordSign(_ n: Int, into log: inout [String]) {
    if n > 0 {
        log.append("pos")
    } else if n == 0 {
        log.append("zero")
    } else {
        log.append("neg")
    }
}

var log: [String] = []
recordSign(4, into: &log)
recordSign(0, into: &log)
recordSign(-9, into: &log)
print(log)
