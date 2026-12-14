void recordSign(int n, array<string> &inout log) {
    if (n > 0) {
        log.insertLast("pos");
    } else if (n == 0) {
        log.insertLast("zero");
    } else {
        log.insertLast("neg");
    }
}

void main() {
    array<string> log;
    recordSign(4, log);
    recordSign(0, log);
    recordSign(-2, log);
    print(log[0] + "," + log[1] + "," + log[2] + "\n");
}
