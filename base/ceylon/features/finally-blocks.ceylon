import ceylon.collection { ArrayList }

void runWithCleanup(Boolean shouldFail, ArrayList<String> log) {
    try {
        log.add("open");
        if (shouldFail) {
            throw Exception("work failed");
        }
    } finally {
        log.add("closed");
    }
}

shared void run() {
    value okLog = ArrayList<String>();
    runWithCleanup(false, okLog);
    print(okLog);

    value failLog = ArrayList<String>();
    try {
        runWithCleanup(true, failLog);
    } catch (Exception error) {
        print(failLog);
    }
}
