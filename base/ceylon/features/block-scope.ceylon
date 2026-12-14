[Integer, Integer] blockScopeDemo() {
    Integer total = 10;
    variable Integer innerTotal = 0;
    if (true) {
        Integer total = 25;
        innerTotal = total;
    }
    return [innerTotal, total];
}

shared void run() {
    value [innerTotal, outerTotal] = blockScopeDemo();
    print("(``innerTotal``, ``outerTotal``)");
}
