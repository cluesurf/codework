function record_sign(n, log) {
    if (n > 0) {
        array_push(log, "pos");
    } else if (n == 0) {
        array_push(log, "zero");
    } else {
        array_push(log, "neg");
    }
}
