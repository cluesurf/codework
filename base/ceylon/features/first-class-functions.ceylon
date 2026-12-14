Integer addOne(Integer x) => x + 1;
Integer square(Integer x) => x * x;

Integer applyAll([Integer(Integer)*] operations, Integer start) {
    variable Integer current = start;
    for (operation in operations) {
        current = operation(current);
    }
    return current;
}

shared void run() {
    print(applyAll([addOne, square], 3));
}
