int sum_all(int ... values) {
    int total = 0;
    foreach (values, int value) {
        total += value;
    }
    return total;
}

int main() {
    write("%d %d\n", sum_all(1, 2, 3, 4), sum_all());
    return 0;
}
