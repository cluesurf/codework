Integer(Integer) makeAdder(Integer step) => (Integer n) => n + step;

shared void run() {
    value addFive = makeAdder(5);
    print(addFive(7));
    print(makeAdder(10)(3));
}
