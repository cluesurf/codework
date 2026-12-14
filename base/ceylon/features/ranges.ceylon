Integer sumEvenRange(Integer start, Integer finish, Integer step) {
    variable Integer total = 0;
    for (n in (start..finish).by(step)) {
        total += n;
    }
    return total;
}

shared void run() {
    print(sumEvenRange(2, 10, 2));
}
