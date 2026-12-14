void record_sign (int n, GenericArray<string> log) {
    if (n > 0) {
        log.add ("pos");
    } else if (n == 0) {
        log.add ("zero");
    } else {
        log.add ("neg");
    }
}

void main () {
    var log = new GenericArray<string> ();
    record_sign (4, log);
    record_sign (0, log);
    record_sign (-9, log);
    print ("%s %s %s\n", log[0], log[1], log[2]);
}
