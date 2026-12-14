fn record_sign(number: i32, ref log: Array<ByteArray>) {
    if number > 0 {
        log.append("pos");
    } else if number == 0 {
        log.append("zero");
    } else {
        log.append("neg");
    }
}

fn main() {
    let mut log: Array<ByteArray> = array![];
    record_sign(4, ref log);
    record_sign(0, ref log);
    record_sign(-9, ref log);

    assert_eq!(log, array!["pos", "zero", "neg"]);
}
