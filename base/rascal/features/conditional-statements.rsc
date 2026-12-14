module Conditionals

list[str] recordSign(int n, list[str] log) {
    if (n > 0) {
        log += ["pos"];
    } else if (n == 0) {
        log += ["zero"];
    } else {
        log += ["neg"];
    }
    return log;
}
