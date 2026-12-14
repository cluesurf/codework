void main () {
    int count = 10;
    int* ptr = &count;
    *ptr = 25;
    print ("%d\n", count);
}
