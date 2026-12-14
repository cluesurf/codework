Integer sumPositive([Integer*] items) {
    variable Integer total = 0;
    for (item in items) {
        if (item < 0) {
            continue;
        }
        total += item;
    }
    return total;
}

shared void run() {
    print(sumPositive([3, -1, 4, -2, 5]));
    print(sumPositive([-5, -1]));
}
