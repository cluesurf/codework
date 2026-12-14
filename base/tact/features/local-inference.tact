fun summarize(): Int {
    let count = 42;
    let scores: map<Int, Int> = emptyMap();
    scores.set(0, 15);
    scores.set(1, 25);
    let size = 0;
    foreach (_, _ in scores) {
        size += 1;
    }
    return count + size;
}
