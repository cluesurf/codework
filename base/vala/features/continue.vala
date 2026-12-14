int sum_positive (int[] items) {
    int total = 0;
    foreach (int item in items) {
        if (item < 0) {
            continue;
        }
        total += item;
    }
    return total;
}

void main () {
    print ("%d\n", sum_positive (new int[] { 3, -1, 4, -2, 5 }));
    print ("%d\n", sum_positive (new int[] { -5, -1 }));
}
