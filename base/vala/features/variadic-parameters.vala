int sum_all (int count, ...) {
    var list = va_list ();
    int total = 0;
    for (int index = 0; index < count; index++) {
        total += list.arg<int> ();
    }
    return total;
}

void main () {
    print ("%d\n", sum_all (4, 1, 2, 3, 4));
    print ("%d\n", sum_all (0));
}
