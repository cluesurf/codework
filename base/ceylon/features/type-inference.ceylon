Integer sumDoubled() {
    value numbers = [1, 2, 3];
    value doubled = [for (n in numbers) n * 2];
    variable value total = 0;
    for (item in doubled) {
        total += item;
    }
    return total;
}

shared void run() {
    print(sumDoubled());
}
