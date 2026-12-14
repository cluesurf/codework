fn record_sign(n: i32, log: &mut List<string>): void {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

fn main(): i32 {
    var log: List<string> = List<string>.new();
    record_sign(4, &mut log);
    record_sign(0, &mut log);
    record_sign(-2, &mut log);
    return if log.len() == 3 { 0 } else { 1 };
}
