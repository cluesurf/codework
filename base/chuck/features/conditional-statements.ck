fun void recordSign(int n, string log[]) {
    if (n > 0) {
        log << "pos";
    } else if (n == 0) {
        log << "zero";
    } else {
        log << "neg";
    }
}

string log[0];
recordSign(5, log);
recordSign(0, log);
recordSign(-2, log);
<<< log[0], log[1], log[2] >>>;
