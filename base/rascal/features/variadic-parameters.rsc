module Variadic

int sumAll(int nums...) {
    int total = 0;
    for (int n <- nums) {
        total += n;
    }
    return total;
}

int demoSum() = sumAll(1, 2, 3, 4);
