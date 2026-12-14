fn record_sign(n: int, log: mut [string]) {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

fn main() {
    let mut log: [string] = [];
    record_sign(4, log);
    record_sign(0, log);
    record_sign(-9, log);
    print(log);
}
