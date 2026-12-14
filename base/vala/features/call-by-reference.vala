void swap_values (ref int left, ref int right) {
    int saved = left;
    left = right;
    right = saved;
}

void main () {
    int alpha = 10;
    int beta = 25;
    swap_values (ref alpha, ref beta);
    print ("%d %d\n", alpha, beta);
}
