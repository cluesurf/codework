int sum_slice (int[] slice) {
    int total = 0;
    foreach (int value in slice) {
        total += value;
    }
    return total;
}

void main () {
    int[] items = { 10, 20, 30, 40, 50 };
    unowned int[] middle = items[1:4];
    print ("%d\n", sum_slice (middle));
}
