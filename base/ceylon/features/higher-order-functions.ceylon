Integer applyTwice(Integer(Integer) operation, Integer start)
        => operation(operation(start));

shared void run() {
    print(applyTwice((Integer x) => x + 3, 4));
    print(applyTwice((Integer x) => x * 2, 3));
}
