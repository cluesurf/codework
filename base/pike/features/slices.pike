int sum_middle(array(int) items) {
    // Pike slice bounds are inclusive: 1..3 selects indices 1, 2, and 3.
    array(int) middle = items[1..3];
    int total = 0;
    foreach (middle, int value) {
        total += value;
    }
    return total;
}

int main() {
    write("%d\n", sum_middle(({ 10, 20, 30, 40, 50 })));
    return 0;
}
