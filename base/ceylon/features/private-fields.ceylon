class SecretCounter() {
    variable Integer count = 0;

    shared Integer next() {
        count += 1;
        return count;
    }
}

shared void run() {
    value counter = SecretCounter();
    print(counter.next());
    print(counter.next());
    // counter.count; // Compile-time error: count is not shared
}
