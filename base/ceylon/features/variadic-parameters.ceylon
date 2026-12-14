Integer sumAll(Integer* numbers) {
    variable Integer total = 0;
    for (number in numbers) {
        total += number;
    }
    return total;
}

shared void run() {
    print(sumAll(1, 2, 3, 4));
    print(sumAll());
}
