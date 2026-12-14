fn record_sign(number: i32, log: &mut Vec<&'static str>) {
    if number > 0 {
        log.push("pos");
    } else if number == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

fn main() {
    let mut log = Vec::new();
    record_sign(4, &mut log);
    record_sign(0, &mut log);
    record_sign(-9, &mut log);
    assert_eq!(log, vec!["pos", "zero", "neg"]);
    println!("{log:?}");
}
