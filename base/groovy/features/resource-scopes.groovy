class MockLock implements Closeable {
    final List<String> log

    MockLock(List<String> log) {
        this.log = log
        this.log << 'acquired'
    }

    @Override
    void close() {
        log << 'released'
    }
}

def okLog = []
new MockLock(okLog).withCloseable { okLog << 'work' }
assert okLog == ['acquired', 'work', 'released']

def failLog = []
try {
    new MockLock(failLog).withCloseable { throw new RuntimeException('boom') }
} catch (RuntimeException ignored) {
}
assert failLog == ['acquired', 'released']
println([okLog, failLog])
