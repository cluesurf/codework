fn record_sign(number: i32, log: &mut Vec<&'static str>) {
    if number > 0 {
        log.push("pos");
    } else if number == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

#[kani::proof]
fn verify_conditional_statements() {
    let mut positive_log = Vec::new();
    record_sign(4, &mut positive_log);
    assert_eq!(positive_log, ["pos"]);

    let mut zero_log = Vec::new();
    record_sign(0, &mut zero_log);
    assert_eq!(zero_log, ["zero"]);

    let mut negative_log = Vec::new();
    record_sign(-9, &mut negative_log);
    assert_eq!(negative_log, ["neg"]);
}
