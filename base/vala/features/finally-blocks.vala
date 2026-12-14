errordomain TaskError {
    FAILED
}

void run_with_cleanup (bool should_fail, GenericArray<string> log) throws TaskError {
    try {
        log.add ("open");
        if (should_fail) {
            throw new TaskError.FAILED ("forced failure");
        }
    } finally {
        log.add ("closed");
    }
}

void main () {
    bool[] cases = { false, true };
    foreach (bool should_fail in cases) {
        var log = new GenericArray<string> ();
        try {
            run_with_cleanup (should_fail, log);
        } catch (TaskError error) {}
        print ("fail=%s: %s, %s\n", should_fail.to_string (), log[0], log[1]);
    }
}
