void main () {
    int[] values = { 10, 20, 30, 40 };
    int* ptr = &values[0];

    int third = *(ptr + 2);
    int* fourth = ptr + 3;
    ulong distance = ((ulong) fourth - (ulong) ptr) / sizeof (int);

    print ("%d %lu\n", third, distance);
}
