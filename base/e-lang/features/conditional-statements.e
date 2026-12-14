def record_sign(n :int, log) {
    if (n > 0) {
        log.push("pos")
    } else if (n == 0) {
        log.push("zero")
    } else {
        log.push("neg")
    }
}

def log := [].diverge()
record_sign(4, log)
record_sign(0, log)
record_sign(-2, log)
println(log.snapshot())
