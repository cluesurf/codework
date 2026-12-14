fn record_sign(n: i32, log: u8[:][>..]) {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

fn main() {
    var log: u8[:][>..] = [];
    record_sign(5, log);
    record_sign(0, log);
    record_sign(-2, log);
    print(log[0], " ", log[1], " ", log[2]);
}
