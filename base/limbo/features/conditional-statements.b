Log: adt {
    entries: list of string;
};

record_sign(n: int, log: ref Log) {
    if (n > 0) {
        log.entries = "pos" :: log.entries;
    } else if (n == 0) {
        log.entries = "zero" :: log.entries;
    } else {
        log.entries = "neg" :: log.entries;
    }
}
