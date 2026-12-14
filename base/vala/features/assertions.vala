int positive_ratio (int numerator, int denominator) {
    assert (denominator > 0);
    return numerator / denominator;
}

void main () {
    print ("%d\n", positive_ratio (10, 2));
    // positive_ratio (10, 0); // aborts with assertion failure
}
