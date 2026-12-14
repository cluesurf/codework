import ceylon.collection { ArrayList }

void recordSign(Integer n, ArrayList<String> log) {
    if (n > 0) {
        log.add("pos");
    } else if (n == 0) {
        log.add("zero");
    } else {
        log.add("neg");
    }
}

shared void run() {
    value log = ArrayList<String>();
    recordSign(4, log);
    recordSign(0, log);
    recordSign(-9, log);
    print(log);
}
