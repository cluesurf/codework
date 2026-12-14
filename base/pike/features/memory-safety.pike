int sum_slice(array(int) slice) {
    int total = 0;
    foreach (slice, int item) {
        total += item;
    }
    return total;
}

int main() {
    // Reference-counted, bounds-checked arrays prevent dangling references.
    array(int) values = ({ 2, 4, 6 });
    int total = sum_slice(values);
    values += ({ 8 });
    write("sum=%d length=%d\n", total, sizeof(values));
    return 0;
}
