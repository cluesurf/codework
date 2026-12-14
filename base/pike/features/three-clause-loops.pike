int sum_powers_below(int limit) {
    int total = 0;
    for (int value = 1; value < limit; value *= 2) {
        total += value;
    }
    return total;
}

int main() {
    write("%d %d\n", sum_powers_below(100), sum_powers_below(10));
    return 0;
}
