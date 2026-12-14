func record_sign(n, log) {
    if n > 0 {
        log.append("pos")
    } maybe n == 0 {
        log.append("zero")
    } else {
        log.append("neg")
    }
}

entries = []
record_sign(4, entries)
record_sign(0, entries)
record_sign(-2, entries)
print(entries)
