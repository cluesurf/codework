int probe_count = 0;

int(0..1) safe_divides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

int(0..1) probe_side_effect() {
    probe_count += 1;
    return 1;
}

int main() {
    int(0..1) divided = safe_divides(0, 10);
    int(0..1) skipped = 1 || probe_side_effect();
    write("divided=%d skipped=%d probes=%d\n", divided, skipped, probe_count);
    return 0;
}
