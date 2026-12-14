module signs

pub def record_sign(n: int, log: mut list<string>) {
    if n > 0 {
        log.push("pos")
    } else if n == 0 {
        log.push("zero")
    } else {
        log.push("neg")
    }
}

test "records sign into log" {
    let mut log: list<string> = []
    record_sign(5, log)
    record_sign(0, log)
    record_sign(-1, log)
    assert log == ["pos", "zero", "neg"]
}
