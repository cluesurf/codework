void recordSign(int n, List<String> log) {
    if (n > 0) {
        log << 'pos'
    } else if (n == 0) {
        log << 'zero'
    } else {
        log << 'neg'
    }
}

def log = []
recordSign(4, log)
recordSign(0, log)
recordSign(-9, log)
assert log == ['pos', 'zero', 'neg']
println log
