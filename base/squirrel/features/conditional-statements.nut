function record_sign(n, log) {
    if (n > 0) {
        log.append("pos");
    } else if (n == 0) {
        log.append("zero");
    } else {
        log.append("neg");
    }
}

local log = [];
record_sign(7, log);
record_sign(0, log);
record_sign(-3, log);
print(log[0] + "," + log[1] + "," + log[2] + "\n");
