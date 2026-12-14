shared void run() {
    Integer base = 10;
    Integer next = base + 5;
    // base = 20; // Compile-time error: bindings are immutable by default

    variable Integer count = 0;
    count += 2;
    print("base=``base`` next=``next`` count=``count``");
}
