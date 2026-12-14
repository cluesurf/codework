module FinallyDemo

list[str] runWithCleanup(bool shouldFail) {
    list[str] log = [];
    try {
        log += ["open"];
        if (shouldFail) {
            throw "boom";
        }
    } catch str _: {
        log += ["handled"];
    } finally {
        log += ["closed"];
    }
    return log;
}
