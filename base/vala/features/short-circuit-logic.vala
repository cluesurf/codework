int probe_count = 0;

bool safe_divides (int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

bool probe_side_effect () {
    probe_count++;
    return true;
}

void main () {
    bool divided = safe_divides (0, 10);
    bool skipped = true || probe_side_effect ();
    assert (!divided && skipped && probe_count == 0);
    print ("%s %s %d\n", divided.to_string (), skipped.to_string (), probe_count);
}
