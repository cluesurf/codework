fn record_sign(n: int, log: &mut [str]) {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}
