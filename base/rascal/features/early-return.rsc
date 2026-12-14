module EarlyReturn

int firstEven(list[int] nums) {
    for (int n <- nums) {
        if (n % 2 == 0) {
            return n;
        }
    }
    return -1;
}
