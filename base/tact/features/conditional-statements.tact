fun recordSign(n: Int, log: StringBuilder): String {
    if (n > 0) {
        log.append("pos");
    } else if (n == 0) {
        log.append("zero");
    } else {
        log.append("neg");
    }
    return log.toString();
}
