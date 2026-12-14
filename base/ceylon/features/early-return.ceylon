Integer firstEven([Integer*] numbers) {
    for (number in numbers) {
        if (number % 2 == 0) {
            return number;
        }
    }
    return -1;
}

shared void run() {
    print(firstEven([1, 3, 8, 10]));
    print(firstEven([1, 3, 5]));
}
