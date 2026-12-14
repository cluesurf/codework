log =

defineTest(record_sign) {
    n = $$1
    greaterThan(n, 0) {
        log += pos
    } else:equals(n, 0) {
        log += zero
    } else {
        log += neg
    }
    export(log)
    return(true)
}

record_sign(5)
record_sign(0)
record_sign(-3)
message($$log)
