Integer base = 10;

Integer addBase(Integer x) => x + base;

Integer callWithLocalBase() {
    Integer base = 100;
    return addBase(5);
}

shared void run() {
    print(callWithLocalBase());
}
