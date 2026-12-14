int factorial(int limit) {
    int product = 1;
    for (int step = 2; step <= limit; step++) {
        product *= step;
    }
    return product;
}

int main() {
    int power = 2 ** 100;
    write("%d\n%d\n", power, factorial(30));
    return 0;
}
