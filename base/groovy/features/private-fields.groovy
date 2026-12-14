import groovy.transform.CompileStatic

@CompileStatic
class SecretCounter {
    private int count = 0

    int next() {
        count++
        return count
    }
}

@CompileStatic
void runDemo() {
    def counter = new SecretCounter()
    assert counter.next() == 1
    assert counter.next() == 2
    // counter.count // compile error under @CompileStatic: cannot access private field
    println counter.next()
}

runDemo()
