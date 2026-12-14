fn record_sign(n, log) {
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
    log
}

let log = [];
log = record_sign(4, log);
log = record_sign(0, log);
log = record_sign(-2, log);
print(log); // ["pos", "zero", "neg"]
