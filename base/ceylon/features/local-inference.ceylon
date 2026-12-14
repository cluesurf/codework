Integer summarize() {
    value count = 42;
    value scores = [1.5, 2.5];
    return count + scores.size;
}

shared void run() {
    print(summarize());
}
