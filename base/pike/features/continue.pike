int sum_positive(array(int) items) {
    int total = 0;
    foreach (items, int item) {
        if (item < 0) {
            continue;
        }
        total += item;
    }
    return total;
}

int main() {
    write("%d %d\n", sum_positive(({ 3, -1, 4, -2, 5 })), sum_positive(({ -5, -1 })));
    return 0;
}
