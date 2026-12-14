fn check_bindings() -> (int, int) {
    let base = 10;
    let next = base + 5;
    // base = 20; // compile error: bindings are immutable by default
    let mut counter = 0;
    counter = counter + 1;
    counter = counter + 1;
    return (next, counter);
}
